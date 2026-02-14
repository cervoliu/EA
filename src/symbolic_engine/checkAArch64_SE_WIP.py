from typing import Set, Tuple, Dict
from triton import *
from transformer import parse_formula_file
from functools import reduce
import logging
import time
import os
import sys
from asm2byte import asmFile2Byte, asmStr2Byte, DEF_TEXT_ADDR
from elf2byte import elfFile2Byte
import json
from enum import Enum, auto
from basicConfig import *

retStatmentBytes = bytes.fromhex(asmStr2Byte("ret", method=DEF_ASM_METHOD)[0])

""" assemble asm file from `path` to bytes"""
def loadAsmFile(path: str, start=DEF_TEXT_ADDR, method=DEF_ASM_METHOD) -> Tuple[bytes, int]:
    asmByteStr, entryAddr = asmFile2Byte(path=path, method=method, text=start)
    if asmByteStr:
        rawBytes = bytes.fromhex(asmByteStr)
        return rawBytes, entryAddr
    else:
        print(f"ERROR: `{path}` can not be coverted.")
        sys.exit(-1)

class symbolic_engine:
    class SOLVEMETHOD(Enum):
        EMPTY = auto()
        MERGE_REG = auto()
        MERGE_MEM = auto()
        MERGE_EVERYTHING = auto()
    
    class CHECKMODE(Enum):
        WHOLEMEM = auto()
        PERBYTE = auto()

    memPrefix = "mem"
    addrPrefix = "addr"

    def __init__(self, **args) -> None:
        # args
        self.identifier = args.get('logger_name', 'SymbolicExecution engine')
        self.solveMethod = args.get('solveMethod', self.SOLVEMETHOD.EMPTY)
        self.loopBound = args.get('loopBound', 4)
        self.callBound = args.get('callBound', 4)
        self.solverTimeout = args.get('sto', 0)
        self.stackArray = args.get('stackArray', False) # use independent array to model stack
        self.checkMode = args.get('checkMode', self.CHECKMODE.WHOLEMEM)
        self.directByte = args.get('directByte', False)
        self.retRegName = 'x0'
        self.casePerPath = args.get('casePerPath', 1)  # test case num per path
        self.solver = SOLVER.BITWUZLA
        self.verbose = args.get('verbose', False)
        self.textAddr = args.get('text', DEF_TEXT_ADDR) # the address of .text
        self.entryAddr = self.textAddr # the address of the entry function
        # utils
        self.byteCache: Dict[str, Tuple[bytes, int]] = dict()
        self.ctx = TritonContext(ARCH.AARCH64)
        # Get the Register type from the context for isinstance checks
        # FIXME: this is a temporary hack to get the Register type
        # Since triton does not export Register type directly
        # TODO: modify triton to export Register type
        global Register
        Register = type(self.ctx.getRegister('x0'))
        self.logger = logging.getLogger(self.identifier)
        # mem record
        self.read_mem = set()
        self.write_mem = set()
        # reg record
        self.read_reg = set()
        # preCond
        self.preCond = []
        self.preCondFile = ""
        # post set args
        self.setReturnRegisterName(args.get('retReg', 'x0'))
        self.setSolver(args.get('solver', 'bitwuzla'))

    def setPreCondFile(self, path: str):
        self.logger.info(f"Set precondition file path to {path}.")
        self.preCondFile = path

    def setPreCondMode(self):
        self.ctx.setMode(MODE.MEMORY_ARRAY, True)
        if self.stackArray:
            self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)

    def setCasePerPath(self, num: int):
        self.logger.info(f"Set case per path to {num}.")
        self.casePerPath = num

    def setReturnRegisterName(self, regName):
        # Extended functionality to process comma-delimited input strings
        if regName is None or regName.strip() == "":
            self.retRegName = None
            self.logger.info("Set return register to None (Do not do register equivalence check).")
            return
        
        reg_names = [name.strip() for name in regName.split(',')]
        valid_registers = []
        invalid_registers = []

        # Validate each register name in the comma-separated list
        for name in reg_names:
            retReg = self.getRegisterByName(name)
            if retReg:
                valid_registers.append(name)
            else:
                invalid_registers.append(name)

        # Handle validation results
        if invalid_registers:
            self.logger.error(f"Invalid return register name(s): {', '.join(invalid_registers)}. " +
                    "Ignoring invalid registers.")
    
        if valid_registers:
            self.retRegName = valid_registers  # Now store a list instead of single string
            self.logger.info(f"Set return registers to: {', '.join(valid_registers)}.")
        else:
            self.retRegName = None
            self.logger.error("No valid return registers provided. " +
                    "Set return register to None (Do not do register equivalence check).")

    def setCheckMode(self, checkMode: CHECKMODE):
        assert isinstance(checkMode, self.CHECKMODE), f"{checkMode} is not a engine.CHECKMODE"
        self.checkMode = checkMode
        self.logger.info(f"Set checkmode to {checkMode}.")

    def getRegisterByName(self, regName):
        for reg in self.ctx.getAllRegisters():
            if reg.getName() == regName:
                return reg
        return None

    def enableStackArray(self):
        self.logger.info(f"Enable stack array mode.")
        self.stackArray = True
    
    def disableStackArray(self):
        self.logger.info(f"Disable stack array mode.")
        self.stackArray = False

    def setSolverTimeOut(self, timeout: int):
        self.solverTimeout = timeout
    
    def getSolverTimeOut(self):
        return self.solverTimeout

    def setSolveMethod(self, method: SOLVEMETHOD):
        self.solveMethod = method
    
    def getSolveMethod(self):
        return self.solveMethod

    def readMemCallback(self, ctx: TritonContext, memAccess:MemoryAccess):
        """Collect every read mem"""
        self.read_mem.add(memAccess)

    def writeMemCallback(self, ctx, memAccess:MemoryAccess, value):
        # if memAccess.getLeaAst():
        if not self.stackArray or \
            (not memAccess.getBaseRegister() or memAccess.getBaseRegister().getName() != ctx.registers.sp.getName()):
            self.logger.debug(f"collect written memory {memAccess}")
            self.write_mem.add(memAccess)

    def clearReadMemRecord(self):
        self.read_mem.clear()

    def clearWrittenMemRecord(self):
        self.write_mem.clear()
    
    def clearAllMemRecord(self):
        self.clearReadMemRecord()
        self.clearWrittenMemRecord()

    def readRegCallback(self, ctx: TritonContext, reg):
        """Collect every read mem"""
        self.logger.debug(f"collect read reg {reg}")
        self.read_reg.add(ctx.getParentRegister(reg))

    def clearReadRegRecord(self):
        self.read_reg.clear()

    def clearAllRegRecord(self):
        self.clearReadRegRecord()

    def clearAllRecord(self):
        self.clearAllMemRecord()
        self.clearAllRegRecord()

    def clearPreCondFile(self):
        self.setPreCondFile("")

    def setSolver(self, solver: str):
        if solver == 'z3':
            self.logger.info("Set smt solver to Z3.")
            self.solver = SOLVER.Z3
        elif solver == 'bitwuzla':
            self.logger.info("Set smt solver to BITWUZLA.")
            self.solver = SOLVER.BITWUZLA
        else:
            self.logger.error(f"Invalid solver: {solver}. Default to Z3.")
            self.solver = SOLVER.Z3
        self.ctx.setSolver(self.solver)

    def getSolver(self):
        return self.ctx.getSolver()
    
    def setLoopBound(self, loopBound: int):
        self.logger.info(f"Set loop bound to {loopBound}.")
        self.loopBound = loopBound
    
    def setCallBound(self, callBound: int):
        self.logger.info(f"Set call bound to {callBound}.")
        self.callBound = callBound

    def addPreCond(self, preCond):
        self.preCond.append(preCond)
    
    def setPreCondByFile(self):
        if self.preCondFile:
            self.preCond = parse_formula_file(self.preCondFile, self.ctx)
        
    def loadProgram(self, path, directByte=False):
        """Load program from path, and set the entry address."""
        assert os.path.isfile(path), f"{path} is not a program file path"
        # if the file path is an asm (.s) file
        # NOTE: it is assumed that the entry function of the asm file is `main`
        # and that the start address of main is at the beginning of .text
        if path.endswith('.s'):
            if not path in self.byteCache:
                if not directByte:
                    byte, entryAddr = loadAsmFile(path, start=self.textAddr)
                else:
                    with open(path, 'rb') as f:
                        byte = f.read()
                #endif
                byte += retStatmentBytes
                self.byteCache[path] = byte, entryAddr
            programBytes, self.entryAddr = self.byteCache[path]
            self.ctx.EA_setOnlyConcreteMemoryAreaValue(self.entryAddr, programBytes, False)
        elif path.endswith('.elf'):
            if not path in self.byteCache:
                programBytes, textAddr, entryAddr = elfFile2Byte(path)
                self.byteCache[path] = programBytes, textAddr, entryAddr
            #endif
            programBytes, self.textAddr, self.entryAddr = self.byteCache[path]
            self.ctx.EA_setOnlyConcreteMemoryAreaValue(self.textAddr, programBytes, False)
    
    def init_ctxt(self, path):
        """Setup memory and register values."""
        self.loadProgram(path, directByte=self.directByte)

    def dumpCexToJson(self, cex, outputPath):
        with open(outputPath, 'w') as f:
            json.dump(cex, f, indent=2)

    def parseCexFromJson(self, cexPath) -> dict:
        with open(cexPath, 'r') as f:
            cex = json.load(f)
        return cex

    def postProcess_cex(self, cex, path1, path2):
        def exec_cex(path):
            self.ctx.reset()
            self.ctx.setSolver(self.solver)
            self.ctx.addCallback(CALLBACK.GET_CONCRETE_MEMORY_VALUE, self.readMemCallback)
            self.ctx.addCallback(CALLBACK.GET_CONCRETE_REGISTER_VALUE, self.readRegCallback)
            self.ctx.addCallback(CALLBACK.SET_CONCRETE_MEMORY_VALUE, self.writeMemCallback)
            self.ctx.setMode(MODE.MEMORY_ARRAY, True)
            if self.stackArray:
                self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
            self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
            self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)
            self.seed_ctxt(seed=cex)
            self.init_ctxt(path)
            self.clearAllRecord()
            self.seed_emulate()
        usedMem = set()
        readReg = set()
        def collect_usedAddr():
            def collect_mem(mem):
                for memAccess in mem:
                    size = memAccess.getSize()
                    addr = memAccess.getAddress()
                    while size > 0:
                        # Note: in triton is uint64 automatiz rounded
                        # in python, we have to do it ourselves
                        byteAddr = (addr + size - 1) & 0xffffffffffffffff
                        usedMem.add(byteAddr)
                        size -= 1
            collect_mem(self.read_mem)
            collect_mem(self.write_mem)
            return usedMem
        def collect_readReg():
            nonlocal readReg
            readReg = readReg.union(map(lambda r: r.getName(), self.read_reg))
        def run_and_collect(path):
            exec_cex(path)
            collect_usedAddr()
            collect_readReg() 
        
        self.symbolize_all_regs()
        cex = self.regular_model(cex)
        run_and_collect(path1)
        if path2:
            run_and_collect(path2)
        # regularize seed
        rand_mem_flag = "rand_memory"
        regular_cex = {"flag": {rand_mem_flag: True}}
        default_mem_value = cex.get(DEF_MEM_PREFIX, 0x00)
        default_stack_value = cex.get(DEF_STACK_PREFIX, 0x00)
        # memory
        for k, v in list(cex.items()):
            if isinstance(k, str) and k.startswith(MEM_PREFIX):
                real_addr = int(k[len(MEM_PREFIX): ], base=16)
                if real_addr in usedMem:  # we filter unused mem
                    regular_cex[k] = v  # same
                else:
                    self.logger.debug(f"Cex generation: filtered unused mem: {k}: {v}")
            elif isinstance(k, str) and k.startswith(STACK_PREFIX):
                regular_cex[k] = v  # same
            elif isinstance(k, str) and k.startswith(DEF_MEM_PREFIX):
                # exists memory model
                regular_cex["flag"][rand_mem_flag] = False
            elif isinstance(k, str) and k.startswith(DEF_STACK_PREFIX):
                pass # ignore
            else:   # register
                regular_cex[REG_PREFIX + k.getName()] = v
                readReg.discard(k.getName())
            # endif
        # endfor
        # default register
        readReg.discard("pc")  # we dont need pc
        for reg_name in readReg:
            regular_cex[REG_PREFIX + reg_name] = 0
        # regularize mem
        for addr in usedMem:
            # count head 0
            zero_cnt = 16 - len(hex(addr)[2:])
            if self.solver == SOLVER.Z3:
                key = MEM_PREFIX + ('0' * zero_cnt) + hex(addr)[2:]
            elif self.solver == SOLVER.BITWUZLA:
                key = MEM_PREFIX + hex(addr)[2:]
            else:
                raise ValueError(f"Unexpected solver setting: {self.solver}")
            # Note: maybe buggy when add stack prefix? -- default to memory prefix
            if key not in regular_cex:
                self.logger.debug(f"Adding cex model: default read memory {hex(addr)} to {default_mem_value}\tKey: {key}")
                regular_cex[key] = default_mem_value
        # endfor
        # post process cex
        regular_cex.pop(REG_PREFIX + "xzr", None)
        regular_cex.pop(REG_PREFIX + "wzr", None)
        return regular_cex

    def seed_ctxt(self, seed: dict):
        """Seed registers and mems"""
        for key, val in list(seed.items()):
            if not isinstance(val, int):
                # try to convert val to int
                try:
                    val = int(val, 0)
                except ValueError:
                    val = int(val, 16)
                except Exception:
                    self.logger.error(f"Invalid seed value: {val}. Must be an integer.")
                    continue
                seed[key] = val

        self.logger.debug(f"init seed... Seed: {seed}")
        # first set default value
        default_mem_value = seed.get(DEF_MEM_PREFIX, 0x00)
        self.ctx.EA_setDefaultMemoryValue(default_mem_value)
        self.logger.debug(f"setting the default memory value to {hex(default_mem_value)}")
        default_stack_value = seed.get(DEF_STACK_PREFIX, 0x00)
        self.ctx.EA_setDefaultStackValue(default_stack_value)
        self.logger.debug(f"setting the default stack value to {hex(default_stack_value)}")

        # set register
        for k, v in list(seed.items()):
            if isinstance(k, Register) and self.ctx.isRegister(k):
                self.logger.debug(f"set register {k} to {v}")
                self.ctx.setConcreteRegisterValue(k, v)
            elif isinstance(k, str) and k.startswith(REG_PREFIX):
                k = k.replace(REG_PREFIX, "")
                reg = self.getRegisterByName(k)
                if reg:
                    self.logger.debug(f"set register {k} to {v}")
                    self.ctx.setConcreteRegisterValue(reg, v)
                else:
                    self.logger.warning(f"register {k} not found")

        # set memory
        for k, v in list(seed.items()):
            if isinstance(k, str) and k.startswith(MEM_PREFIX):                
                addr_str = k.replace(MEM_PREFIX, "").strip()
                address = None

                def try_parse_int(s):
                    try:
                        return int(s, 0)
                    except Exception:
                        try:
                            return int(s, 16)
                        except Exception:
                            return None

                # try straightforward numeric parsing first
                address = try_parse_int(addr_str)

                # if addr looks like 'x...' we must distinguish register-name (x2) vs solver-hex (x8000...)
                if address is None and isinstance(addr_str, str) and addr_str.startswith('x'):
                    tail = addr_str[1:]
                    # if tail is purely digits and likely a register index (x0..x31), treat as register name
                    if tail.isdigit() and 0 <= int(tail) <= 31:
                        regname = addr_str
                        regobj = self.getRegisterByName(regname)
                        if regobj:
                            # look for register value in seed under possible keys
                            candidates = [regobj, REG_PREFIX + regname, regname]
                            for ck in candidates:
                                if ck in seed:
                                    candidate_val = seed[ck]
                                    if isinstance(candidate_val, int):
                                        address = candidate_val
                                        break
                                    else:
                                        parsed = try_parse_int(candidate_val)
                                        if parsed is not None:
                                            address = parsed
                                            break
                    else:
                        # treat as solver hex like x800000... -> parse tail as hex
                        parsed = try_parse_int(tail)
                        if parsed is not None:
                            address = parsed

                # as a last attempt, if addr_str directly names a register (e.g., 'x2') even if not pure digit
                if address is None:
                    regobj = self.getRegisterByName(addr_str)
                    if regobj:
                        candidates = [regobj, REG_PREFIX + addr_str, addr_str]
                        for ck in candidates:
                            if ck in seed:
                                candidate_val = seed[ck]
                                if isinstance(candidate_val, int):
                                    address = candidate_val
                                    break
                                else:
                                    parsed = try_parse_int(candidate_val)
                                    if parsed is not None:
                                        address = parsed
                                        break

                if address is None:
                    self.logger.error(f"Could not resolve memory address from key {k} (addr part '{addr_str}'), skipping.")
                    continue

                value = v
                self.ctx.EA_setOnlyConcreteMemoryValue(MemoryAccess(address, CPUSIZE.BYTE), value, False)
                self.logger.debug(f"setting the memory address {hex(address)} to byte {hex(v)}")
            elif isinstance(k, str) and k.startswith(STACK_PREFIX):
                addr_str = k.replace(STACK_PREFIX, "").strip()
                address = None

                def try_parse_int_stack(s):
                    try:
                        return int(s, 0)
                    except Exception:
                        try:
                            return int(s, 16)
                        except Exception:
                            return None

                address = try_parse_int_stack(addr_str)
                if address is None and isinstance(addr_str, str) and addr_str.startswith('x'):
                    tail = addr_str[1:]
                    if tail.isdigit() and 0 <= int(tail) <= 31:
                        regname = addr_str
                        regobj = self.getRegisterByName(regname)
                        if regobj:
                            candidates = [regobj, REG_PREFIX + regname, regname]
                            for ck in candidates:
                                if ck in seed:
                                    candidate_val = seed[ck]
                                    if isinstance(candidate_val, int):
                                        address = candidate_val
                                        break
                                    else:
                                        parsed = try_parse_int_stack(candidate_val)
                                        if parsed is not None:
                                            address = parsed
                                            break
                    else:
                        parsed = try_parse_int_stack(tail)
                        if parsed is not None:
                            address = parsed

                if address is None:
                    regobj = self.getRegisterByName(addr_str)
                    if regobj:
                        candidates = [regobj, REG_PREFIX + addr_str, addr_str]
                        for ck in candidates:
                            if ck in seed:
                                candidate_val = seed[ck]
                                if isinstance(candidate_val, int):
                                    address = candidate_val
                                    break
                                else:
                                    parsed = try_parse_int_stack(candidate_val)
                                    if parsed is not None:
                                        address = parsed
                                        break

                if address is None:
                    self.logger.error(f"Could not resolve stack address from key {k} (addr part '{addr_str}'), skipping.")
                    continue

                value = v
                memAccess = MemoryAccess(address, CPUSIZE.BYTE)
                memAccess.setBaseRegister(self.ctx.registers.sp)
                self.ctx.EA_setOnlyConcreteMemoryValue(memAccess, value, False)
                self.logger.debug(f"setting the stack address {hex(address)} to byte {hex(v)}")

    def symbolize_all_regs(self):
        blockNames = {"wsp"}
        for reg in self.ctx.getAllRegisters():
            try:
                if reg.getName() not in blockNames:
                    if reg.getId() == self.ctx.getParentRegister(reg).getId():
                        self.ctx.symbolizeRegister(reg, reg.getName())
            except TypeError as e:
                # print(f"Warning: No symbolic value for {reg.getName()} since it is immutable.")
                pass
            # end try

    def symbolize_inputs(self, seed: dict):
        """Add symbols in memory/register for seed."""
        self.ctx.reset()
        self.ctx.setSolver(self.solver)
        # self.ctx.addCallback(CALLBACK.GET_CONCRETE_MEMORY_VALUE, self.readMemCallback)
        self.ctx.addCallback(CALLBACK.SET_CONCRETE_MEMORY_VALUE, self.writeMemCallback)
        self.ctx.setMode(MODE.MEMORY_ARRAY, True)
        if self.stackArray:
            self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)
        # self.ctx.concretizeAllMemory()
        # self.ctx.concretizeAllRegister()
        # self.ctx.concretizeAllMemory()
        # for address, value in list(seed.items()):
        #     self.ctx.setConcreteMemoryValue(address, value)
        #     self.ctx.symbolizeMemory(MemoryAccess(address, CPUSIZE.BYTE))
        #     self.ctx.symbolizeMemory(MemoryAccess(address+1, CPUSIZE.BYTE)

        """Seed registers and mems for taken branches."""
        self.seed_ctxt(seed)

        """Symbolize all registers."""
        self.symbolize_all_regs()

        # add preCond?
        if not self.preCond and self.preCondFile:
            self.setPreCondByFile()

    def seed_emulate(self):
        """Emulate one run, return (retRegAst, memoryAst, path_condition)."""
        
        def show_path(execute_path):
            self.logger.debug("detailed paths:")
            for instruction in execute_path:
                pc = hex(instruction[0])
                instr = instruction[1]
                self.logger.debug(f"{pc}\t\t\t{instr}")
            self.logger.debug("")

        pc = self.entryAddr
        stack_depth = 1
        frame_visit = [dict()] # A stack of dict, maps address to its visited times for each calling frame
        execute_path = []

        while pc and stack_depth:
            if not self.ctx.isConcreteMemoryValueDefined(pc, 4):
                self.logger.warning(f"Attempting to execute uninitialized memory address {hex(pc)}, drop this path")
                return None
            
            addr_visit = frame_visit[-1] # the dict of the current stack frame
            addr_visit[pc] = addr_visit.get(pc, 0) + 1
            if addr_visit[pc] > self.loopBound:
                self.logger.warning(f"address {hex(pc)} reaches loop bound {self.loopBound}")
                # show_path(execute_path)
                return None

            # self.logger.debug(f"The value of x2, x3 before executing {hex(pc)} is {hex(self.ctx.getConcreteRegisterValue(self.ctx.registers.x2))};{hex(self.ctx.getConcreteRegisterValue(self.ctx.registers.x3))}. ")

            opcode = self.ctx.getConcreteMemoryAreaValue(pc, 4, False)
            instruction = Instruction(pc, opcode)

            # Snapshot registers before executing this instruction
            prev_regs = {}
            try:
                for reg in self.ctx.getAllRegisters():
                    try:
                        parent = self.ctx.getParentRegister(reg)
                    except Exception:
                        continue
                    if reg.getId() == parent.getId():
                        try:
                            prev_regs[reg.getName()] = self.ctx.getConcreteRegisterValue(reg)
                        except Exception:
                            prev_regs[reg.getName()] = None
            except Exception:
                prev_regs = {}

            # Clear per-instruction records so write_mem/read_reg only capture this instruction
            self.clearAllRecord()

            # Execute instruction
            self.ctx.processing(instruction)

            inst_str = instruction.getDisassembly()

            # Snapshot registers after executing this instruction
            after_regs = {}
            try:
                for reg in self.ctx.getAllRegisters():
                    try:
                        parent = self.ctx.getParentRegister(reg)
                    except Exception:
                        continue
                    if reg.getId() == parent.getId():
                        try:
                            after_regs[reg.getName()] = self.ctx.getConcreteRegisterValue(reg)
                        except Exception:
                            after_regs[reg.getName()] = None
            except Exception:
                after_regs = {}

            # Compute register changes
            reg_changes = []
            for k, nv in after_regs.items():
                pv = prev_regs.get(k)
                if pv is None and nv is not None:
                    reg_changes.append((k, None, nv))
                elif pv != nv:
                    reg_changes.append((k, pv, nv))

            # Collect memory writes for this instruction
            mem_writes = []
            for memAccess in self.write_mem:
                try:
                    addr = memAccess.getAddress()
                    size = memAccess.getSize()
                    val = self.ctx.getConcreteMemoryAreaValue(addr, size, False)
                    # Normalize value to hex string
                    if isinstance(val, int):
                        mask = (1 << (size * 8)) - 1
                        hexval = hex(val & mask)
                    elif isinstance(val, (bytes, bytearray)):
                        hexval = '0x' + ''.join(f"{b:02x}" for b in val)
                    else:
                        hexval = str(val)
                    mem_writes.append((addr, size, hexval))
                except Exception:
                    continue

            # Log a richer per-instruction report
            if reg_changes or mem_writes:
                self.logger.debug(f"After executing {instruction} -- Detailed changes:")
                if reg_changes:
                    for (name, pv, nv) in reg_changes:
                        if pv is None:
                            self.logger.debug(f"  REG {name}: (unset) -> {hex(nv) if isinstance(nv, int) else nv}")
                        else:
                            pv_s = hex(pv) if isinstance(pv, int) else pv
                            nv_s = hex(nv) if isinstance(nv, int) else nv
                            self.logger.debug(f"  REG {name}: {pv_s} -> {nv_s}")
                if mem_writes:
                    for (addr, size, hexval) in mem_writes:
                        self.logger.debug(f"  MEM @[0x{addr:x}] (size={size}): {hexval}")
            else:
                self.logger.debug(f"After executing {instruction} -- No visible register/memory changes.")
            # if the instruction is function call (`bl` or `blr`)
            if inst_str.startswith("bl ") or inst_str.startswith("blr "):
                stack_depth += 1
                if stack_depth > self.callBound:
                    self.logger.warning(f"the path reaches call bound {self.callBound}")
                    # show_path(execute_path)
                    return None
                frame_visit.append(dict())
            elif opcode == retStatmentBytes: # ret
                stack_depth -= 1
                frame_visit.pop()
            pc = self.ctx.getConcreteRegisterValue(self.ctx.registers.pc)
            execute_path.append((pc, inst_str))
        # endwhile

        # show_path(execute_path)

        """ return value """
        # path condition
        pathCondition = self.ctx.getPathPredicate()

        # get return multi registers
        retRegs_expr = {}
        if self.retRegName:
            for reg_name in self.retRegName:
                reg_obj = self.getRegisterByName(reg_name)
                if reg_obj:
                    retReg = self.ctx.getSymbolicRegister(reg_obj)
                    if retReg:
                        retRegs_expr[reg_name] = retReg.getAst()
                    else:
                        self.logger.debug(f"Register {reg_name}: No symbolic value")
                else:
                    self.logger.debug(f"Register {reg_name}: Not found")

        # memory
        # whole array
        memoryAst = self.ctx.EA_getMemoryArrayAst()
        if self.checkMode == self.CHECKMODE.WHOLEMEM:
            return retRegs_expr, memoryAst, pathCondition 
        # process written mem, (addrAst, valueAst) per byte
        ast = self.ctx.getAstContext()
        gpr_size = self.ctx.getGprBitSize()
        memoryDict = dict()
        self.logger.debug(f"write mem: {self.write_mem}")
        for memAccess in self.write_mem:
            size = memAccess.getSize()
            addr = memAccess.getAddress()
            originAccessAst = memAccess.getLeaAst() if memAccess.getLeaAst() is not None else ast.bv(addr, gpr_size)
            while size > 0:
                accessAst = ast.bvadd(originAccessAst, ast.bv(size - 1, gpr_size))
                valueAst = ast.select(memoryAst, accessAst)
                memoryDict.update({accessAst: valueAst})
                size -= 1
        self.logger.debug(f"memoryDict: {memoryDict}")
        return retRegs_expr, memoryDict, pathCondition

    def regular_model(self, model):
        seed = dict()
        for k, v in list(model.items()):
            # Get the symbolic variable assigned to the model
            # Save the new input as seed.
            try:
                symVar = self.ctx.getSymbolicVariable(k)
                if symVar.getType() == SYMBOLIC.REGISTER_VARIABLE: 
                    # Register case
                    seed.update({self.ctx.getRegister(symVar.getOrigin()): v.getValue()})
                else:
                    # Mem case
                    seed.update({symVar.getAlias(): v.getValue()})
                    pass
            except TypeError as e:
                self.logger.debug(f"{e}\tk: {k}\tv: {v}")
                # NOTE: this is not elegant, however, currently we dont know why variable is dead
                if str(e).count("This symbolic variable is dead.") > 0:
                    seed.update({self.ctx.getRegister(v.getVariable().getAlias()): v.getValue()})
                else:
                    seed.update({v.getVariable().getAlias(): v.getValue()})
        # endfor
        return seed

    def new_inputs(self, visitedBranches: Set[int]):
        """Look for another branching using current constraints found."""
        astCtxt = self.ctx.getAstContext()

        # Set of new inputs
        inputs = list()

        # Get path constraints from the last execution
        pco = self.ctx.getPathConstraints()

        # We start with any input. T (Top)
        previousConstraints = astCtxt.equal(astCtxt.bvtrue(), astCtxt.bvtrue())

        # Go through the path constraints
        for pc in pco:
            # If there is a condition
            if pc.isMultipleBranches():
                # Get all branches
                branches = pc.getBranchConstraints()
                for branch in branches:
                    # Get the constraint of the branch which has been not taken
                    if branch['isTaken'] == False:
                        constraint = astCtxt.land([previousConstraints, branch['constraint']] + self.preCond)
                        constraintHash = constraint.getHash()
                        if constraintHash not in visitedBranches:
                            visitedBranches.add(constraintHash)
                            self.logger.debug(f"Asking seed constraint {constraint}...")
                            model, status, solvingTime = self.ctx.getModel(constraint, status=True, timeout=self.solverTimeout)
                            if status == SOLVER_STATE.TIMEOUT:
                                raise TimeoutError(f"Timeout {solvingTime}ms for seed generation.")
                            self.logger.debug(f"Done seed model solving... Model: {model}")
                            seed = self.regular_model(model)
                            if seed:
                                inputs.append(seed)
                # endfor
                
            # Update the previous constraints with true branch to keep a good path.
            previousConstraints = astCtxt.land([previousConstraints, pc.getTakenPredicate()])
            # Path record

        # Clear the path constraints to be clean at the next execution.
        self.ctx.clearPathConstraints()
        # Clear memRecord for next execution
        self.clearWrittenMemRecord()

        return inputs

    def generate_test_case(self, pathCondition, program_path):
        if not self.preCond and self.preCondFile:
            self.setPreCondByFile()
        if self.preCond:
            ast = self.ctx.getAstContext()
            pathCondition = ast.land([pathCondition] + self.preCond)
        # print(f"in get models: {pathCondition}")
        models, status, solvingTime = self.ctx.getModels(pathCondition, limit=self.casePerPath, status=True, timeout=self.solverTimeout)
        # print(f"out get models: {pathCondition}")
        if status == SOLVER_STATE.SAT:
            # res = []
            # for m in models:
            #     res.append(self.postProcess_cex(self.regular_model(m), program_path, None))
            # return res
            self.logger.debug(f"models of test case {pathCondition}: {models}")
            if not models:
                self.logger.warning("path condition is TRUE -- there is no other path, and therefore there is no `necessary` input for the only path")
            return list(map(lambda m: self.postProcess_cex(m, program_path, None), models))
        elif status == SOLVER_STATE.TIMEOUT:
            self.logger.warning(f"Timeout {solvingTime}s for test case generation.")
        # endif
        return []

    def generate_init_seed(self):
        init_seed = list([{self.ctx.registers.x0: 0x50000}])
        if not self.preCond and self.preCondFile:
            self.symbolize_all_regs()
            self.setPreCondByFile()
        if self.preCond:
            ast = self.ctx.getAstContext()
            dummy = [ast.equal(ast.bvtrue(), ast.bvtrue())]
            constraint = ast.land(dummy + self.preCond)
            self.logger.debug(f"Asking precondition constraint {constraint}...")
            model, status, _ = self.ctx.getModel(constraint, status=True, timeout=self.solverTimeout)
            self.logger.debug(f"Done precondition init model solving... Model: {model}")
            if status == SOLVER_STATE.SAT:
                seed = self.regular_model(model)
                # NOTE: maybe wrong if precond is unsat?
                if seed:
                    init_seed = [dict(seed)]
            elif status == SOLVER_STATE.UNSAT:
                self.logger.warning(f"The condition in {self.preCondFile} is unsat.")
                return []
            elif status == SOLVER_STATE.TIMEOUT:
                self.logger.warning(f"Solving precondition in {self.preCondFile} timed out. Using default seed.")
                raise TimeoutError(f"Timeout {self.solverTimeout}s for initial seed generation.")

        return init_seed


    def symbolicExecution(self, path, tc_path=None):
        """Found every seed so that every branch will be taken."""
        self.logger.info(f"==== Concolic executing {path} ====")
        # We start the execution with a random value where x0 is 0x50000.
        generatedInput = list()
        worklist = self.generate_init_seed()

        # visited branches
        visitedBranches = set()

        # result
        result = []

        # test cases
        testCases = []
        pathConditions = []
        pathHashes = set()

        while worklist:
            # Take the first seed
            seed = worklist[0]

            self.logger.debug(f"Symbolic execution with seed: {seed}")

            # Symbolize inputs
            self.symbolize_inputs(seed)

            # Init context memory
            self.init_ctxt(path)

            # Emulate
            retVal = self.seed_emulate()
            if retVal is not None:
                _, _, pathCondition = retVal
                pathHash = pathCondition.getHash()
                if pathHash not in pathHashes:
                    result.append(retVal)
                    pathHashes.add(pathHash)
                    pathConditions.append(pathCondition)
                    # testCases.extend(self.generate_test_case(pathCondition, path))
            else:
                self.logger.warning("---- Encountering execution bound. Early stopping... ----")
                # return result

            generatedInput += [dict(seed)]
            del worklist[0]

            # By default, generate new inputs for untaken branches.
            # If `self.disable_new_inputs` is set (e.g., from external script), skip exploration
            # and only use the injected/initial seeds.
            if getattr(self, 'disable_new_inputs', False):
                newInputs = []
            else:
                newInputs = self.new_inputs(visitedBranches)

            for inputs in newInputs:
                if inputs not in generatedInput and inputs not in worklist:
                    # note: not working for mem symbol
                    worklist += [dict(inputs)]
        
        self.logger.info(f"===== Done symbolic execution. Number of paths: {len(result)} =====")
        self.logger.debug(f"Visited Pathes: {pathConditions}")
        if tc_path is not None:
            for pathCondition in pathConditions:
                testCases.extend(self.generate_test_case(pathCondition, path))
            self.logger.info(f"===== Dumping test cases to {tc_path}. Counts: {len(testCases)}. =====")
            self.dumpCexToJson(testCases, tc_path)

        return result

    def checkResultEquivalence(self, result1, result2):
        """Check equivalence of two execution result."""
        if not result1:
            self.logger.warning("---- No execution result for file1. ----")
        
        if not result2:
            self.logger.warning("---- No execution result for file2. ----")

        ast = self.ctx.getAstContext()
        timeoutCnt = 0
        unknownCnt = 0
        oomCnt = 0

        def solve(constraint):
            nonlocal timeoutCnt, unknownCnt, oomCnt
            self.logger.debug(f"Solving: {constraint}")
            model, status, solvingTime = self.ctx.getModel(constraint, status=True, timeout=self.solverTimeout)
            if self.verbose:
                self.logger.info(f"Smt solver solving Time: {solvingTime}ms. SAT Status: {status}.")
            unsound_msg = "Equivalence is therefore unsound. However, inequivalence is still sound."
            if status == SOLVER_STATE.SAT:
                if not model:
                    self.logger.info("Any value can satisfy this constraint.")
                else:
                    self.logger.info(f"Sat model: {model}.")
                # endif
                # print(f"The Sat Smt is:\n{self.ctx.liftToSMT(self.ctx.newSymbolicExpression(constraint), assert_=True)}")
                return True, model
            elif status == SOLVER_STATE.TIMEOUT:
                self.logger.warning(f"Timeout for this solving task. {unsound_msg}")
                # print(f"The timeout Smt is:\n{self.ctx.liftToSMT(self.ctx.newSymbolicExpression(constraint), assert_=True)}")
                timeoutCnt += 1
                return False, None
            elif status == SOLVER_STATE.UNKNOWN:
                self.logger.warning(f"Unknown for this solving task. {unsound_msg}")
                unknownCnt += 1
                return False, None
            elif status == SOLVER_STATE.OUTOFMEM:
                self.logger.warning(f"OOM for this solving task. {unsound_msg}")
                oomCnt += 1
                return False, None
            elif status == SOLVER_STATE.UNSAT:
                return False, None
            else:
                self.logger.error(f"Unknown solver status: {status}. Aborting...")
                sys.exit(status)

        self.logger.info(f"Path count of the first program: {len(result1)}")
        self.logger.info(f"Path count of the second program: {len(result2)}")

        if self.retRegName != None:
            self.logger.info("Checking register equivalence.")            
            if result1 and result2 and self.solveMethod == self.SOLVEMETHOD.MERGE_REG or self.solveMethod == self.SOLVEMETHOD.MERGE_EVERYTHING:
                self.logger.info("Using merge strategy to check register equivalence.")
                # try merge
                def mergeVal(v1, v2):
                    val1, mem1, pc1 = v1
                    val2, mem2, pc2 = v2
                    return  ast.ite(pc1, val1, val2), [], ast.lor([pc1, pc2])
                # merge everything -> benifit proving, decrease cex finding
                register1 = [reduce(mergeVal, result1)]
                register2 = [reduce(mergeVal, result2)]
            else:
                register1 = result1
                register2 = result2

            # endif
            # self.logger.debug(f"Result 1: {result1}")
            # self.logger.debug(f"Result 2: {result2}")
            for res1 in register1:
                for res2 in register2:
                    res1Regs, _, pathCond1 = res1
                    res2Regs, _, pathCond2 = res2
    
                    # create all inequality constraints
                    reg_inequality_constraints = []
                    for reg_name in self.retRegName:
                        if reg_name in res1Regs and reg_name in res2Regs:
                            reg_inequality_constraints.append(res1Regs[reg_name] != res2Regs[reg_name])
    
                    if not reg_inequality_constraints:
                        continue
        
                    if len(reg_inequality_constraints) == 1:
                        any_reg_inequal = reg_inequality_constraints[0]
                    else:
                        any_reg_inequal = ast.lor(reg_inequality_constraints)
    
                    self.logger.debug(f"reg inequal expr: {any_reg_inequal}")
                    constraint = ast.land([
                        any_reg_inequal,
                        pathCond1,
                        pathCond2,
                    ] + self.preCond)

                    res, model = solve(constraint)
                    if res:
                        self.logger.info("RESULT: Registers Inequivalence.")
                        return False, model
        else:
            self.logger.info("Skip register equivalence check since return register is set to None.")
        
        if self.checkMode == self.CHECKMODE.WHOLEMEM:
            self.logger.info("Checking whole memory equivalence.")
            for res1 in result1:
                for res2 in result2:
                    _, memoryArray1, pathCond1 = res1
                    _, memoryArray2, pathCond2 = res2
                    constraint = ast.land([pathCond1, pathCond2, memoryArray1 != memoryArray2] + self.preCond)
                    # print("\nSMT:\n" + f"{self.ctx.liftToSMT(self.ctx.newSymbolicExpression(constraint))}" + "\n")
                    res, model = solve(constraint)
                    if res:
                        self.logger.info("RESULT: Memory Inequivalence.")
                        return False, model
                # endfor
            # endfor
        elif self.checkMode == self.CHECKMODE.PERBYTE:
            self.logger.info("Checking memory equivalence per byte.")
            for res1 in result1:
                for res2 in result2:
                    _, memoryBytes1, pathCond1 = res1
                    _, memoryBytes2, pathCond2 = res2
                    pathCrossConstraint = ast.land([pathCond1, pathCond2] + self.preCond)
                    pathCross, pathCrossModel = solve(pathCrossConstraint)
                    # First solve a total model
                    if pathCross:
                        if self.solveMethod == self.SOLVEMETHOD.MERGE_MEM or self.solveMethod == self.SOLVEMETHOD.MERGE_EVERYTHING:
                            self.logger.info("Using merge strategy to check byte equivalence.")
                            bytesConstraint = None
                            for addr1, byte1 in memoryBytes1.items():
                                for addr2, byte2 in memoryBytes2.items():
                                    onebyteConstraint = ast.land([addr1 == addr2, byte1 != byte2])
                                    bytesConstraint = onebyteConstraint if not bytesConstraint else ast.lor([bytesConstraint, onebyteConstraint])
                            # endfor
                            if bytesConstraint is not None:
                                constraint = ast.land([pathCond1, pathCond2, bytesConstraint] + self.preCond)
                                res, model = solve(constraint)
                                if res:
                                    self.logger.info("RESULT: Memory Inequivalence.")
                                    return False, model
                        else:
                            # Cross
                            for addr1, byte1 in memoryBytes1.items():
                                iscross = False
                                for addr2, byte2 in memoryBytes2.items():
                                    crossConstraint = ast.land([pathCond1, pathCond2, addr1 == addr2] + self.preCond)
                                    canCross, _ = solve(crossConstraint)
                                    if canCross:
                                        iscross = True
                                        constraint = ast.land([pathCond1, pathCond2, addr1 == addr2, byte1 != byte2] + self.preCond)
                                        res, model = solve(constraint)
                                        if res:
                                            self.logger.info("RESULT: Memory Inequivalence.")
                                            return False, model
                                # endfor
                                if not iscross:
                                    # this means addr1 can not be reached by program2, which is an error
                                    return False, pathCrossModel
                            # endfor
                            # NOTE: need extra cross examination for addr2
                    # endif
                # endfor
            # endfor
        else:
            self.logger.error(f"Error: Unknown mode {self.checkMode}.")
            raise ValueError(f"[CheckResultEquivalence] Wrong check mode {self.checkMode}")
        # endif
        if (IMPROPER_CNT := timeoutCnt + oomCnt + unknownCnt)  > 0:
            self.logger.warning(f"Waring: equal result is unsound due to {IMPROPER_CNT} unexpected tasks.")
        self.logger.info("RESULT: Equal.")   
        return True, None

    def check2AsmEquivalence(self, path1, path2, cexPath=None):
        self.clearAllRecord()
        # self.logger.info(f"==== Using solver {self.getSolver()} ====")
        self.logger.info(f"==== Comparing {path1} and {path2} ====")
        start = time.time()
        result_code1 = self.symbolicExecution(path1)
        self.clearAllRecord()
        result_code2 = self.symbolicExecution(path2)
        result, model = self.checkResultEquivalence(result_code1, result_code2)
        end = time.time()
        runningTimtStr = f"Running time: {time.strftime('%H:%M:%S', time.gmtime(end-start))}."
        self.logger.info(runningTimtStr)
        if cexPath and not result:
            regular_cex = self.postProcess_cex(model, path1, path2)
            self.dumpCexToJson(regular_cex, cexPath)
            self.logger.info(f"==== Dumping counterexample to {cexPath} ====")

        return result, model
