from __future__ import annotations
from typing import Set, Tuple, Dict, List
from triton import *
from transformer import parse_formula_file
from functools import reduce, cache
from smtCache import SmtCache
from setCache import SetCache
from pathCache import PathCache
from modelCache import ModelCache
import logging
import os
import sys
from asm2byte import asmFile2Byte, asmStr2Byte, DEF_TEXT_ADDR
import json
from enum import Enum, auto
import resource
from basicConfig import *
import lief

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

    class TimeTracker:
        """
        All time metrics are CPU time by resource.getrusage(resource.RUSAGE_THREAD)
        """
        def __init__(self):
            self.symExe_usr = []
            self.symExe_sys = []

            self.eqCheck_usr = []
            self.eqCheck_sys = []

            self.simp_usr = []
            self.simp_sys = []
            self.simp_calls = 0

            self.solver_usr = []
            self.solver_sys = []
            self.solver_calls = 0

            self.solver_by_triton = []

        def show(self, logger):

            logger.info(f"================================")
            logger.info(f"equivalence checking time:")
            logger.info(f"CPU: {sum(self.eqCheck_usr) + sum(self.eqCheck_sys)}")
            logger.info(f"usr: {sum(self.eqCheck_usr)}")
            logger.info(f"sys: {sum(self.eqCheck_sys)}")
            logger.info(f"================================")
            logger.info(f"solver time:")
            logger.info(f"solver time by triton: {sum(self.solver_by_triton)}")
            logger.info(f"CPU: {sum(self.solver_usr) + sum(self.solver_sys)}")
            logger.info(f"usr: {sum(self.solver_usr)}")
            logger.info(f"sys: {sum(self.solver_sys)}")
            logger.info(f"solver calls: {self.solver_calls}")
            logger.info(f"================================")
            logger.info(f"simplify time:")
            logger.info(f"CPU: {sum(self.simp_usr) + sum(self.simp_sys)}")
            logger.info(f"usr: {sum(self.simp_usr)}")
            logger.info(f"sys: {sum(self.simp_sys)}")
            logger.info(f"simplify calls: {self.simp_calls}")
            logger.info(f"================================")

        def clear(self):
            self.symExe_usr.clear()
            self.symExe_sys.clear()

            self.eqCheck_usr.clear()
            self.eqCheck_sys.clear()

            self.simp_usr.clear()
            self.simp_sys.clear()
            self.simp_calls = 0

            self.solver_usr.clear()
            self.solver_sys.clear()
            self.solver_calls = 0

            self.solver_by_triton.clear()

    memPrefix = "mem"
    addrPrefix = "addr"

    def __init__(self, **args) -> None:
        # args
        self.identifier = args.get('logger_name', 'SymbolicExecution engine')
        self.loopBound = args.get('loopBound', 4)
        self.callBound = args.get('callBound', 4)
        self.solverTimeout = args.get('sto', 0)
        self.stackArray = args.get('stackArray', False) # use independent array to model stack
        self.checkMode = args.get('checkMode', self.CHECKMODE.WHOLEMEM)
        self.directByte = args.get('directByte', False)
        self.entryFunc = args.get('entryFunc', None)
        # cache
        self.useTrivialCache = args.get('useTrivialCache', False)
        self.useRedundantCache = args.get('useRedundantCache', False)
        self.useUnsatCoreCache = args.get('useUnsatCoreCache', False)
        self.useRPC = args.get('useRPC', False)
        self.useRUC = args.get('useRUC', False)
        self.modelReuse = args.get('modelReuse', False)
        self.modelGeneralize = args.get('modelGeneralize', False)
        self.useSimplify = args.get('useSimplify', True)
        self.useEPC = args.get('useEPC', False)
        self.useIPC = args.get('useIPC', False)
        self.casePerPath = args.get('casePerPath', 1)  # test case num per path
        self.verbose = args.get('verbose', False)
        self.textAddr = args.get('text', DEF_TEXT_ADDR) # the address of .text
        self.entryAddr = self.textAddr # the address of the entry function
        # utils
        self.byteCache: Dict[str, Tuple[bytes, int]] = dict()
        self.ctx = TritonContext(ARCH.X86_64)
        self.logger = logging.getLogger(self.identifier)
        self.trivialCache = SmtCache()
        self.redundantCache = SmtCache()
        self.rpc = SetCache()
        self.ruc = SetCache()
        self.unsatCoreCache = SetCache()
        self.eqPathRegCache = PathCache()
        self.eqPathMemCache = PathCache()
        self.ineqPathRegCache = PathCache()
        self.ineqPathMemCache = PathCache()
        self.regModelCache = ModelCache()
        self.memModelCache = ModelCache()
        # mem record
        self.read_mem = set()
        self.write_mem = set()
        # reg record
        self.read_reg = set()
        # preCond
        self.preCond = []
        self.preCondFile = ""
        # post set args
        self.setReturnRegisterName(args.get('retReg', 'rax'))
        self.setSolver(args.get('solver', 'z3'))
        self.setSolveMethod(args.get('solveMethod', 'empty'))

        self.timeTracker = self.TimeTracker()
        self.firstRun = True

    def setPreCondFile(self, path: str):
        self.logger.info(f"Set precondition file path to {path}.")
        self.preCondFile = path

    def setCasePerPath(self, num: int):
        self.logger.info(f"Set case per path to {num}.")
        self.casePerPath = num

    def setReturnRegisterName(self, regName):
        retReg = self.getRegisterByName(regName)
        if retReg:
            self.logger.info(f"Set return register to {regName}.")
            self.retRegName = regName
        else:
            self.logger.error(f"Invalid return register name: {regName}. " + 
                              "Set return register to None (Do not do register equivalence check).")
            self.retRegName = None

    def setEntryFunc(self, entryFunc: str):
        """
        For ELF input, if entryFunc is set, the entrypoint of ELF will be overridden.
        """
        self.entryFunc = entryFunc
        self.logger.info(f"Set entry function name to {entryFunc}.")

    def setCheckMode(self, checkMode: CHECKMODE):
        assert isinstance(checkMode, self.CHECKMODE), f"{checkMode} is not an engine.CHECKMODE"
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

    def enableTrivialCache(self):
        self.logger.info(f"Enable trivial cache.")
        self.useTrivialCache = True
    
    def disableTrivialCache(self):
        self.logger.info(f"Disable trivial cache.")
        self.useTrivialCache = False

    def enableRedundantCache(self):
        self.logger.info(f"Enable redundant cache.")
        self.useRedundantCache = True
        
    def disableRedundantCache(self):
        self.logger.info(f"Disable redundant cache.")
        self.useRedundantCache = False
    
    def enableUnsatCoreCache(self):
        self.logger.info(f"Enable unsat core cache.")
        self.useUnsatCoreCache = True

    def disableUnsatCoreCache(self):
        self.logger.info(f"Disable unsat core cache.")
        self.useUnsatCoreCache = False

    def enableSimplify(self):
        self.logger.info(f"Globally enable simplify.")
        self.useSimplify = True
    
    def disableSimplify(self):
        self.logger.info(f"Globally disable simplify.")
        self.useSimplify = False

    def enableEPC(self):
        self.logger.info(f"Enable equivalent path cache.")
        self.useEPC = True

    def disableEPC(self):
        self.logger.info(f"Disable equivalent path cache.")
        self.useEPC = False

    def enableIPC(self):
        self.logger.info(f"Enable inequivalent path cache.")
        self.useIPC = True

    def disableIPC(self):
        self.logger.info(f"Disable inequivalent path cache.")
        self.useIPC = False

    def enableRUC(self):
        self.logger.info(f"Enable RUC.")
        self.useRUC = True

    def disableRUC(self):
        self.logger.info(f"Disable RUC.")
        self.useRUC = False

    def enableRPC(self):
        self.logger.info(f"Enable RPC.")
        self.useRPC = True
    
    def disableRPC(self):
        self.logger.info(f"Disable RPC.")
        self.useRPC = False

    def enableModelReuse(self):
        self.logger.info(f"Enable model reuse.")
        self.modelReuse = True

    def disableModelReuse(self):
        self.logger.info(f"Disable model reuse.")
        self.modelReuse = False

    def enableModelGeneralize(self):
        self.logger.info(f"Enable model generalize.")
        self.modelGeneralize = True

    def disableModelGeneralize(self):
        self.logger.info(f"Disable model generalize.")
        self.modelGeneralize = False

    def setSolverTimeOut(self, timeout: int):
        self.solverTimeout = timeout
    
    def getSolverTimeOut(self):
        return self.solverTimeout

    def setSolveMethod(self, method: str | SOLVEMETHOD):
        if isinstance(method, self.SOLVEMETHOD):
            self.solveMethod = method
            self.logger.info(f"Set solve method to {method}.")
        elif isinstance(method, str):
            match method:
                case 'empty':
                    self.solveMethod = self.SOLVEMETHOD.EMPTY
                case 'reg':
                    self.solveMethod = self.SOLVEMETHOD.MERGE_REG
                case 'mem':
                    self.solveMethod = self.SOLVEMETHOD.MERGE_MEM
                case 'all':
                    self.solveMethod = self.SOLVEMETHOD.MERGE_EVERYTHING
                case _:
                    self.logger.error(f"Invalid solveMethod: {method}. Default to empty.")
                    self.solveMethod = self.SOLVEMETHOD.EMPTY
            self.logger.info(f"Set solve method to {self.solveMethod}.")
    
    def getSolveMethod(self):
        return self.solveMethod

    def readMemCallback(self, ctx: TritonContext, memAccess:MemoryAccess):
        """Collect every read mem"""
        self.read_mem.add(memAccess)

    def writeMemCallback(self, ctx, memAccess:MemoryAccess, value):
        # if memAccess.getLeaAst():
        if not self.stackArray or \
            (not memAccess.getBaseRegister() or memAccess.getBaseRegister().getName() != ctx.registers.rip.getName()):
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
        try:
            binary = lief.parse(path)
        except Exception as e:
            raise RuntimeError(f"Fail to parse ELF file: {path}: {e}") from e
        if self.entryFunc:
            symbol = binary.get_symbol(self.entryFunc)
            if symbol is None or symbol.value == 0:
                raise RuntimeError(f"Entry function symbol {self.entryFunc} not found!")
            self.entryAddr = symbol.value
        else:
            self.entryAddr = binary.entrypoint

        # Collect .text(.*) sections
        text_like_sections = [
            s for s in binary.sections
            if s.name and s.name.startswith('.text') and s.size > 0
        ]

        text_like_sections.sort(key=lambda s: s.virtual_address)
        start_vma = text_like_sections[0].virtual_address
        end_vma = max(s.virtual_address + s.size for s in text_like_sections)
        total_size = end_vma - start_vma

        assembled = bytearray(total_size)
        for sec in text_like_sections:
            sec_start_off = sec.virtual_address - start_vma
            content = bytes(sec.content)  # List[int] -> bytes
            assembled[sec_start_off:sec_start_off + len(content)] = content

        programBytes = bytes(assembled)

        # setup .text section
        self.textAddr = start_vma
        self.ctx.EA_setOnlyConcreteMemoryAreaValue(self.textAddr, programBytes, False)

        # setup .rodata section
        for sec in binary.sections:
            if sec.name and sec.name.startswith('.rodata') and sec.size > 0:
                sec_start_vma = sec.virtual_address
                sec_content = bytes(sec.content)
                self.ctx.EA_setOnlyConcreteMemoryAreaValue(sec_start_vma, sec_content, False)
                
                # setup verification conditions of .rodata constants
                for i in range(len(sec_content)):
                    memAst = self.ctx.getMemoryAst(MemoryAccess(sec_start_vma + i, CPUSIZE.BYTE))
                    self.preCond.append(self.ctx.getAstContext().equal(memAst, self.ctx.getAstContext().bv(sec_content[i], 8)))

    def init_ctxt(self, path):
        """Setup memory and register values."""
        self.loadProgram(path, directByte=self.directByte)

    def dumpCexToJson(self, cex, outputPath):
        with open(outputPath, 'w') as f:
            json.dump(cex, f, indent=2)

    def postProcess_cex(self, cex, path1, path2):
        def exec_cex(path):
            self.reset_engine()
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
        default_mem_value = cex.get(DEF_MEM_MODEL_PREFIX, 0x00)
        default_stack_value = cex.get(DEF_STACK_MODEL_PREFIX, 0x00)
        # memory
        for k, v in list(cex.items()):
            if isinstance(k, str) and k.startswith(MEM_MODEL_PREFIX):
                real_addr = int(k[len(MEM_MODEL_PREFIX): ], base=16)
                if real_addr in usedMem:  # we filter unused mem
                    regular_cex[k] = v  # same
                else:
                    self.logger.debug(f"Cex generation: filtered unused mem: {k}: {v}")
            elif isinstance(k, str) and k.startswith(STACK_MODEL_PREFIX):
                regular_cex[k] = v  # same
            elif isinstance(k, str) and k.startswith(DEF_MEM_MODEL_PREFIX):
                # exists memory model
                regular_cex["flag"][rand_mem_flag] = False
            elif isinstance(k, str) and k.startswith(DEF_STACK_MODEL_PREFIX):
                pass # ignore
            else:   # register
                regular_cex[REG_PREFFIX + k.getName()] = v
                readReg.discard(k.getName())
            # endif
        # endfor
        # default register
        readReg.discard("rip")  # we dont need rip
        for reg_name in readReg:
            regular_cex[REG_PREFFIX + reg_name] = 0
        # regularize mem
        for addr in usedMem:
            # count head 0
            zero_cnt = 16 - len(hex(addr)[2:])
            if self.solver == SOLVER.Z3:
                key = MEM_MODEL_PREFIX + ('0' * zero_cnt) + hex(addr)[2:]
            elif self.solver == SOLVER.BITWUZLA:
                key = MEM_MODEL_PREFIX + hex(addr)[2:]
            else:
                raise ValueError(f"Unexpected solver setting: {self.solver}")
            # Note: maybe buggy when add stack prefix? -- default to memory prefix
            if key not in regular_cex:
                self.logger.debug(f"Adding cex model: default read memory {hex(addr)} to {default_mem_value}\tKey: {key}")
                regular_cex[key] = default_mem_value
        # endfor
        return regular_cex

    def seed_ctxt(self, seed: dict):
        """Seed registers and mems"""
        self.logger.debug(f"init seed... Seed: {seed}")
        # first set default value
        default_mem_value = seed.get(DEF_MEM_MODEL_PREFIX, 0x00)
        self.ctx.EA_setDefaultMemoryValue(default_mem_value)
        self.logger.debug(f"setting the default memory value to {hex(default_mem_value)}")
        default_stack_value = seed.get(DEF_STACK_MODEL_PREFIX, 0x00)
        self.ctx.EA_setDefaultStackValue(default_stack_value)
        self.logger.debug(f"setting the default stack value to {hex(default_stack_value)}")

        # first set register
        for k, v in list(seed.items()):
            if isinstance(k, str):
                pass
            else:
                self.logger.debug(f"set register {k} to {v}")
                self.ctx.setConcreteRegisterValue(k, v)

        for k, v in list(seed.items()):
            if isinstance(k, str) and k.startswith(MEM_MODEL_PREFIX):                
                k = k.replace(MEM_MODEL_PREFIX, "0x")
                address = int(k, 16)
                value = v
                self.ctx.EA_setOnlyConcreteMemoryValue(MemoryAccess(address, CPUSIZE.BYTE), value, False)
                self.logger.debug(f"setting the memory address {hex(address)} to byte {hex(v)}")
            elif isinstance(k, str) and k.startswith(STACK_MODEL_PREFIX):  
                k = k.replace(STACK_MODEL_PREFIX, "0x")
                address = int(k, 16)
                value = v
                memAccess = MemoryAccess(address, CPUSIZE.BYTE)
                memAccess.setBaseRegister(self.ctx.registers.sp)
                self.ctx.EA_setOnlyConcreteMemoryValue(memAccess, value, False)
                self.logger.debug(f"setting the stack address {hex(address)} to byte {hex(v)}") 
            elif isinstance(k, str) and k.startswith(DEF_MEM_MODEL_PREFIX):
                pass # ignore
            elif isinstance(k, str) and k.startswith(DEF_STACK_MODEL_PREFIX):
                pass # ignore
            else:
                pass # register
                # self.logger.debug(f"set register {k} to {v}")
                # self.ctx.setConcreteRegisterValue(k, v)
                # except TypeError:
                #     self.ctx.setConcreteRegisterValue(self.ctx.getRegister(k), v.getValue())
            # endif        
        # endfor

    def reset_engine(self):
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
        # self.ctx.setMode(MODE.AST_OPTIMIZATIONS, True)

    def symbolize_all_regs(self):
        blockNames = {"rsp"}
        registers: List[Register] = sorted(self.ctx.getAllRegisters())
        for reg in registers:
            try:
                if reg.getName() not in blockNames and reg.isMutable():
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
        self.ctx.setAstRepresentationMode(AST_REPRESENTATION.PYTHON)
        if self.stackArray:
            self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)

        """Seed registers and mems for taken branches."""
        self.seed_ctxt(seed)

        """Symbolize all registers."""
        self.symbolize_all_regs()

        # add preCond?
        if not self.preCond and self.preCondFile:
            self.setPreCondByFile()

    class WrapperAstNode:
        def __init__(self, node: AstNode):
            self.node = node
        def __hash__(self):
            return self.node.getHash()
        def __eq__(self, other):
            return isinstance(other, self.__class__) and self.node.equalTo(other.node)
        def __getattr__(self, attr):
            return getattr(self.node, attr)

    @cache
    def simp(self, ast: WrapperAstNode) -> int:
        self.logger.debug(f"Before simplifying ast: {ast.node}")
        start_usage = resource.getrusage(resource.RUSAGE_THREAD)
        res = self.ctx.EA_simplify(ast.node)
        end_usage = resource.getrusage(resource.RUSAGE_THREAD)
        self.logger.debug(f"After simplifying ast: {res}")
        self.timeTracker.simp_usr.append(end_usage.ru_utime - start_usage.ru_utime)
        self.timeTracker.simp_sys.append(end_usage.ru_stime - start_usage.ru_stime)
        self.timeTracker.simp_calls += 1
        return res

    def simplifyAstNode(self, ast: AstNode) -> int:
        if not self.useSimplify: return ast.getHash()
        return self.simp(self.WrapperAstNode(ast))
    
    def checkRedundant(self, cond: AstNode) -> bool:
        """ Using redundant cache to check whether `cond` is SAT.
        Returns True if cond is satisfiable, otherwise False.
        Note: `cond` is usually a path condition.
        """
        if self.useRedundantCache:
            hash = self.simplifyAstNode(cond)
            hit, sat = self.redundantCache.get(hash)
            if hit:
                self.logger.info(f"RC hit: {sat}")
                return sat

        condList = self.splitLandNode(cond)
        simplified_hashes = {}
        for node in condList:
            simplified_hash = self.simplifyAstNode(node)
            simplified_hashes.setdefault(simplified_hash, node)
        condList = list(simplified_hashes.values())
        hashList = list(simplified_hashes.keys())

        if self.useRUC:
            hit, _ = self.ruc.query_subset(hashList)
            if hit:
                self.logger.info("RUC hit.")
                return False

        before_solve_usage = resource.getrusage(resource.RUSAGE_THREAD)
        if self.useRUC:
            _, core, status, solvingTime = self.ctx.getModelwithCore(condList, status=True, timeout=self.solverTimeout)
        else:
            _, status, solvingTime = self.ctx.getModel_list(condList, status=True, timeout=self.solverTimeout)
        after_solve_usage = resource.getrusage(resource.RUSAGE_THREAD)
        self.timeTracker.solver_usr.append(after_solve_usage.ru_utime - before_solve_usage.ru_utime)
        self.timeTracker.solver_sys.append(after_solve_usage.ru_stime - before_solve_usage.ru_stime)
        self.timeTracker.solver_calls += 1
        self.timeTracker.solver_by_triton.append(solvingTime)

        if status == SOLVER_STATE.TIMEOUT:
            raise TimeoutError(f"Timeout {solvingTime}ms for compatibility checking.")
        elif status == SOLVER_STATE.UNSAT:
            if self.useRUC:
                coreHash = [hashList[i] for i in core]
                self.ruc.put(coreHash)
        
        sat = True if status == SOLVER_STATE.SAT else False
        if self.useRedundantCache:
            self.redundantCache.put(hash, sat)

        return sat
        
    def checkEqPath(self, cache: PathCache, p, e) -> bool:
        if cache.query_subset(p, e):
            self.logger.info(f"Eq Path hit. Skip this path.")
            return True
        else:
            self.logger.info("Eq Path miss.")
            return False
        
    def checkInEqPath(self, cache: PathCache, p, e) -> bool:
        if cache.query_superset(p, e):
            self.logger.info(f"InEq Path hit. Program Inequivalent!")
            return True
        else:
            self.logger.info("InEq Path Miss.")
            return False
        
    def seed_emulate(self):
        """
        Emulate one run. if self.checkMode is `WHOLEMEM`, 
        return (retRegAst, memoryAst, path_condition).
        Otherwise, self.checkMode is `PERBYTE`,
        return (retRegAst, memoryDict, path_condition).
        """
        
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

        MAX_X86_INSTR_SIZE = 15  # max instruction length for x86_64

        while pc and stack_depth:
            # Check memory is initialized
            if not self.ctx.isConcreteMemoryValueDefined(pc, 1):
                self.logger.warning(f"Attempting to execute uninitialized memory address {hex(pc)}, drop this path")
                return None

            addr_visit = frame_visit[-1]  # current stack frame visit count
            addr_visit[pc] = addr_visit.get(pc, 0) + 1
            if addr_visit[pc] > self.loopBound:
                self.logger.warning(f"address {hex(pc)} reaches loop bound {self.loopBound}")
                return None

            # Fetch up to 15 bytes from memory for Capstone
            opcode = self.ctx.getConcreteMemoryAreaValue(pc, MAX_X86_INSTR_SIZE, False)
            instruction = Instruction(pc, opcode)

            # Let Capstone/Triton disassemble and determine actual instruction size
            self.ctx.processing(instruction)

            instr_str = instruction.getDisassembly()

            # Display instruction
            self.logger.debug(f"{instruction}")

            # Display symbolic expressions
            for expr in instruction.getSymbolicExpressions():
                self.logger.debug(f"\t {expr}")

            # Handle function calls
            if instr_str.startswith("call "):
                stack_depth += 1
                if stack_depth > self.callBound:
                    self.logger.warning(f"the path reaches call bound {self.callBound}")
                    return None
                frame_visit.append(dict())

            # Handle returns
            elif opcode[:len(retStatmentBytes)] == retStatmentBytes:  # compare only relevant bytes
                stack_depth -= 1
                frame_visit.pop()

            pc = self.ctx.getConcreteRegisterValue(self.ctx.registers.rip)
            execute_path.append((pc, instr_str))

        # show_path(execute_path)

        """ return value """
        # path condition
        pathCondition = self.ctx.getPathPredicate()
        # get return Register
        retReg = self.ctx.getSymbolicRegister(self.getRegisterByName(self.retRegName)) if self.retRegName else None

        # get return register expression
        retReg_expr = retReg.getAst() if retReg else None

        # print(self.ctx.liftToSMT(retReg))
        
        # memory
        # whole array
        memoryAst = self.ctx.EA_getMemoryArrayAst()

        if self.checkMode == self.CHECKMODE.WHOLEMEM:
            return retReg_expr, memoryAst, pathCondition 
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
        return retReg_expr, memoryDict, pathCondition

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
        init_seed = list([{self.ctx.registers.rdi: 0x0}])
        if not self.preCond and self.preCondFile:
            self.symbolize_all_regs()
            self.setPreCondByFile()
        if self.preCond:
            ast = self.ctx.getAstContext()
            dummy = [ast.equal(ast.bvtrue(), ast.bvtrue())]
            constraint = constraint = ast.land(dummy + self.preCond)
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

    @cache
    def symbolicExecution(self, path, tc_path=None):
        """Found every seed so that every branch will be taken."""
        self.clearAllRecord()
        self.logger.info(f"==== Concolic executing {path} ====")
        # We start the execution with a random value where rdi is 0x0.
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

            newInputs = self.new_inputs(visitedBranches)
            # for inputs in newInputs:
            #     worklist += [dict(inputs)]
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
    
    def splitLandNode(self, node: AstNode) -> list[AstNode]:
        if node.getType() == AST_NODE.LAND:
            children = node.getChildren()
            res = []
            for child in children:
                res.extend(self.splitLandNode(child))
            return res
        return [node]

    def modelToConstraint(self, model: Dict[int, SolverModel], list: bool = False):
        """
        Convert the model to constraints. If `list` is True, return a list of constraints.
        Otherwise, return a single constraint.
        """
        constraint = []

        ast = self.ctx.getAstContext()

        # set const array by default mem/stack value
        defaultMemVal, defaultStackVal = 0, 0
        memFlag, stackFlag = False, False
        REGSIZE = self.ctx.getGprBitSize()
        for _, assign in model.items():
            k = assign.getVariable()
            v = assign.getValue()
            if k.getAlias().startswith(DEF_MEM_MODEL_PREFIX): # default memory value
                defaultMemVal = v
                memFlag = True
            elif k.getAlias().startswith(DEF_STACK_MODEL_PREFIX): # default stack value
                defaultStackVal = v
                stackFlag = True
            elif k.getAlias().startswith(MEM_MODEL_PREFIX): # memory
                memFlag = True
            elif k.getAlias().startswith(STACK_MODEL_PREFIX): # stack
                stackFlag = True

        if memFlag:
            memVal = ast.constarray(REGSIZE, defaultMemVal, "memVal" + str(defaultMemVal))
        if self.stackArray and stackFlag:
            stackVal = ast.constarray(REGSIZE, defaultStackVal, "stackVal" + str(defaultStackVal))

        for id, assign in model.items():
            # print(f"id: {id}, assign: {assign}")
            k = assign.getVariable()
            v = assign.getValue()
            # print(f"k: {k}, v: {v}")
            # print(f"alias: {k.getAlias()}, name: {k.getName()}, type: {k.getType()}")

            if k.getType() == SYMBOLIC.REGISTER_VARIABLE:
                regName = k.getAlias()
                # print(f"reg: {regName}")
                regVar = self.ctx.getSymbolicVariable(regName)
                regAst = ast.variable(regVar)
                regVal = ast.bv(v, k.getBitSize())
                # regAst = self.ctx.getSymbolicExpression(id).getAst()
                # print(f"regAst: {regAst}, regVal: {regVal}")
                constraint.append(ast.equal(regAst, regVal))
            elif k.getType() == SYMBOLIC.MEMORY_VARIABLE:
                if k.getAlias().startswith(MEM_MODEL_PREFIX): # memory
                    addr = k.getOrigin()
                    width = k.getBitSize()
                    # print(f"addr: {addr}, width: {width}")
                    memVal = ast.store(memVal, addr, ast.bv(v, width))
                elif k.getAlias().startswith(STACK_MODEL_PREFIX): # stack
                    addr = int(k.getAlias().replace(STACK_MODEL_PREFIX, "0x"), base=16) # k.getOrigin() not work for stack
                    width = k.getBitSize()
                    # print(f"addr: {addr}, width: {width}")
                    stackVal = ast.store(stackVal, addr, ast.bv(v, width))

        if memFlag:
            # the id of the original memory variable is 0.
            memAst = self.ctx.getSymbolicExpression(0).getAst()
            constraint.append(ast.equal(memAst, memVal))

        if self.stackArray and stackFlag:
            # the id of the original stack variable is 1.
            stackAst = self.ctx.getSymbolicExpression(1).getAst()
            constraint.append(ast.equal(stackAst, stackVal))

        if list: return constraint
        if len(constraint) == 1:
            return constraint[0]
        else:
            return ast.land(constraint)

    def intervalConstraint(self, model: Dict[int, SolverModel]):
        """
        Convert the model to interval constraints for generalization.
        """

        delta = [0, 1, 2, 3, 4, 5, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
        constraint = []

        ast = self.ctx.getAstContext()

        # set const array by default mem/stack value
        defaultMemVal, defaultStackVal = 0, 0
        memFlag, stackFlag = False, False
        REGSIZE = self.ctx.getGprBitSize()
        for _, assign in model.items():
            k = assign.getVariable()
            v = assign.getValue()
            if k.getAlias().startswith(DEF_MEM_MODEL_PREFIX): # default memory value
                defaultMemVal = v
                memFlag = True
            elif k.getAlias().startswith(DEF_STACK_MODEL_PREFIX): # default stack value
                defaultStackVal = v
                stackFlag = True
            elif k.getAlias().startswith(MEM_MODEL_PREFIX): # memory
                memFlag = True
            elif k.getAlias().startswith(STACK_MODEL_PREFIX): # stack
                stackFlag = True

        if memFlag:
            memVal = ast.constarray(REGSIZE, defaultMemVal, "memVal" + str(defaultMemVal))
        if self.stackArray and stackFlag:
            stackVal = ast.constarray(REGSIZE, defaultStackVal, "stackVal" + str(defaultStackVal))

        for id, assign in model.items():
            # print(f"id: {id}, assign: {assign}")
            k = assign.getVariable()
            v = assign.getValue()
            # print(f"k: {k}, v: {v}")
            # print(f"alias: {k.getAlias()}, name: {k.getName()}, type: {k.getType()}")

            if k.getType() == SYMBOLIC.REGISTER_VARIABLE:
                regName, w = k.getAlias(), k.getBitSize()
                # print(f"reg: {regName}")
                regVar = self.ctx.getSymbolicVariable(regName)
                regAst = ast.variable(regVar)

                for i in range(1, len(delta)):
                    lst = ast.bv(v + delta[i - 1], w)
                    cur = ast.bv(v + delta[i], w)
                    interval = ast.land([ast.bvsgt(regAst, lst), ast.bvsle(regAst, cur)])
                    constraint.append(ast.lnot(interval))

                    lst = ast.bv(v - delta[i - 1], w)
                    cur = ast.bv(v - delta[i], w)
                    interval = ast.land([ast.bvslt(regAst, lst), ast.bvsge(regAst, cur)])
                    constraint.append(ast.lnot(interval))
                
                constraint.append(ast.bvsge(regAst, ast.bv(v - delta[-1], w)))
                constraint.append(ast.bvsle(regAst, ast.bv(v + delta[-1], w)))

            elif k.getType() == SYMBOLIC.MEMORY_VARIABLE:
                if k.getAlias().startswith(MEM_MODEL_PREFIX): # memory
                    addr = k.getOrigin()
                    width = k.getBitSize()
                    # print(f"addr: {addr}, width: {width}")
                    memVal = ast.store(memVal, addr, ast.bv(v, width))
                elif k.getAlias().startswith(STACK_MODEL_PREFIX): # stack
                    addr = int(k.getAlias().replace(STACK_MODEL_PREFIX, "0x"), base=16) # k.getOrigin() not work for stack
                    width = k.getBitSize()
                    # print(f"addr: {addr}, width: {width}")
                    stackVal = ast.store(stackVal, addr, ast.bv(v, width))

        if memFlag:
            # the id of the original memory variable is 0.
            memAst = self.ctx.getSymbolicExpression(0).getAst()
            constraint.append(ast.equal(memAst, memVal))

        if self.stackArray and stackFlag:
            # the id of the original stack variable is 1.
            stackAst = self.ctx.getSymbolicExpression(1).getAst()
            constraint.append(ast.equal(stackAst, stackVal))

        return constraint

    def intervalGeneralize(self, intervalConstraint: List[AstNode], F: AstNode) -> AstNode:
        """
        Generalize the model constraint using interval constraints.
        """
        constraint = intervalConstraint + [self.ctx.getAstContext().lnot(F)]
        core, status, solvingTime = self.ctx.getUnsatCore(constraint, status=True, timeout=self.solverTimeout)
        if status == SOLVER_STATE.TIMEOUT:
            raise TimeoutError(f"Timeout {solvingTime}ms for model generalization.")
        elif status == SOLVER_STATE.SAT:
            raise RuntimeError(f"Input model is not a model of input formula.")
        elif status == SOLVER_STATE.UNSAT:
            newList = [intervalConstraint[i] for i in core if i < len(intervalConstraint)]
            return self.ctx.getAstContext().land(newList)
    
    def weakerModel(self, mc: AstNode, F: AstNode) -> AstNode:
        """
        Try to find a weaker model constraint for the formula `F`.
        """
        mcList = self.splitLandNode(mc)
        cond = mcList + [self.ctx.getAstContext().lnot(F)]
        core, status, solvingTime = self.ctx.getUnsatCore(cond, status=True, timeout=self.solverTimeout)
        if status == SOLVER_STATE.TIMEOUT:
            raise TimeoutError(f"Timeout {solvingTime}ms for weaker model generation.")
        elif status == SOLVER_STATE.SAT:
            raise RuntimeError(f"Input model is not a model of input formula.")
        elif status == SOLVER_STATE.UNSAT:
            mcList = self.splitLandNode(mc)
            newList = [mcList[i] for i in core if i < len(mcList)]
            if len(newList) == 0: # F itself is valid, we don't need a model
                return None
            elif len(newList) == 1:
                return newList[0]
            else:
                return self.ctx.getAstContext().land(newList)

    def checkResultEquivalence(self, result1, result2):
        """Check equivalence of two execution result."""
        if not result1:
            self.logger.warning("---- No execution result for file1. ----")
        
        if not result2:
            self.logger.warning("---- No execution result for file2. ----")

        # reset context to keep symbolic variable not dead
        self.reset_engine()
        self.symbolize_all_regs()

        ast = self.ctx.getAstContext()
        timeoutCnt = 0
        unknownCnt = 0
        oomCnt = 0

        REGITSIZE = self.ctx.getGprBitSize()
        self.dummyReg = ast.variable(self.ctx.newSymbolicVariable(REGITSIZE, "dummyReg"))
        self.dummyMem = ast.array(REGITSIZE, 0, "dummyMem")

        def solve(constraintList) -> Tuple[bool, dict]:
            constraintList += self.preCond
            constraint = ast.land(constraintList)
            # print("\nSMT:\n" + f"{self.ctx.liftToSMT(self.ctx.newSymbolicExpression(constraint))}" + "\n")
            # Trivial Cache
            # Note: When using cache, the counters only count the first time solving the constraint.
            if self.useTrivialCache:
                hash = self.simplifyAstNode(constraint)
                hit, model = self.trivialCache.get(hash)
                if hit:
                    sat = False if model is None else True
                    self.logger.info(f"TC hit: {sat}")
                    return sat, model
                else:
                    self.logger.info("TC miss.")

            # split contraint into finer grind of conjunctions
            constraintList = self.splitLandNode(constraint)
            simplified_hashes = {}
            for node in constraintList:
                simplified_hash = self.simplifyAstNode(node)
                simplified_hashes.setdefault(simplified_hash, node)
            constraintList = list(simplified_hashes.values())
            hashList = list(simplified_hashes.keys())

            # Unsat Core Cache
            if self.useUnsatCoreCache:

                hit, _ = self.unsatCoreCache.query_subset(hashList)
                if hit:
                    self.logger.info(f"UC hit.")
                    return False, None
                self.logger.info(f"UC miss.")

            nonlocal timeoutCnt, unknownCnt, oomCnt
            self.logger.debug(f"Solving: {constraint}")

            before_solver_usage = resource.getrusage(resource.RUSAGE_THREAD)
            if self.useUnsatCoreCache:
                model, core, status, solvingTime = self.ctx.getModelwithCore(constraintList, status=True, timeout=self.solverTimeout)
            else:
                model, status, solvingTime = self.ctx.getModel_list(constraintList, status=True, timeout=self.solverTimeout)
            after_solver_usage = resource.getrusage(resource.RUSAGE_THREAD)
            self.timeTracker.solver_usr.append(after_solver_usage.ru_utime - before_solver_usage.ru_utime)
            self.timeTracker.solver_sys.append(after_solver_usage.ru_stime - before_solver_usage.ru_stime)
            self.timeTracker.solver_calls += 1
            self.timeTracker.solver_by_triton.append(solvingTime)

            if self.verbose:
                self.logger.info(f"Smt solver solving Time: {solvingTime}ms. SAT Status: {status}.")
            unsound_msg = "Equivalence is therefore unsound. However, inequivalence is still sound."
            
            flag, returnModel = False, None
            
            if status == SOLVER_STATE.SAT:
                if model == {}:
                    self.logger.info("Any value can satisfy this constraint.")
                else:
                    self.logger.info(f"Sat model: {model}.")
                # endif
                # print(f"The Sat Smt is:\n{self.ctx.liftToSMT(self.ctx.newSymbolicExpression(constraint), assert_=True)}")
                flag, returnModel = True, model
            elif status == SOLVER_STATE.TIMEOUT:
                self.logger.warning(f"Timeout for this solving task. {unsound_msg}")
                raise TimeoutError(f"Timeout for this solving task. {constraintList}")
                # print(f"The timeout Smt is:\n{self.ctx.liftToSMT(self.ctx.newSymbolicExpression(constraint), assert_=True)}")
                timeoutCnt += 1
            elif status == SOLVER_STATE.UNKNOWN:
                self.logger.warning(f"Unknown for this solving task. {unsound_msg}")
                raise RuntimeError(f"Unknown for this solving task. {constraintList}")
                unknownCnt += 1
            elif status == SOLVER_STATE.OUTOFMEM:
                self.logger.warning(f"OOM for this solving task. {unsound_msg}")
                oomCnt += 1
            elif status == SOLVER_STATE.UNSAT:
                if self.useUnsatCoreCache:
                    coreHash = [hashList[i] for i in core]
                    self.unsatCoreCache.put(coreHash)
            else:
                self.logger.error(f"Unknown solver status: {status}. Aborting...")
                sys.exit(status)
            # endif

            if self.useTrivialCache:
                self.trivialCache.put(hash, returnModel)
            return flag, returnModel

        self.logger.info(f"Path count of the first program: {len(result1)}")
        self.logger.info(f"Path count of the second program: {len(result2)}")

        if self.firstRun and (self.useEPC or self.useRPC):
            self.firstRun = False
            for index, path1 in enumerate(result1):
                reg1, mem1, pc1 = path1
                pcList1 = set(map(self.simplifyAstNode, self.splitLandNode(pc1)))
                if self.useEPC:
                    self.eqPathRegCache.put(pcList1, self.simplifyAstNode(self.dummyReg == reg1))
                    self.eqPathMemCache.put(pcList1, self.simplifyAstNode(self.dummyMem == mem1))
                if self.useRPC:
                    self.rpc.put(pcList1, [index])

        if self.useIPC:
            for res2 in result2:
                reg2, mem2, pc2 = res2
                pcList2 = set(map(self.simplifyAstNode, self.splitLandNode(pc2)))
                reg2hash, mem2hash = self.simplifyAstNode(self.dummyReg == reg2), self.simplifyAstNode(self.dummyMem == mem2)
                if self.checkInEqPath(self.ineqPathRegCache, pcList2, reg2hash) or \
                    self.checkInEqPath(self.ineqPathMemCache, pcList2, mem2hash):
                    return False, None

        for res2 in result2:
            reg2, mem2, pc2 = res2
            if self.useEPC or self.useRPC:
                pcList2 = set(map(self.simplifyAstNode, self.splitLandNode(pc2)))
            skipReg, skipMem = False, False
            if reg2 is None: skipReg = True
            if self.useEPC:
                reg2hash, mem2hash = self.simplifyAstNode(self.dummyReg == reg2), self.simplifyAstNode(self.dummyMem == mem2)
                skipReg = self.checkEqPath(self.eqPathRegCache, pcList2, reg2hash)
                skipMem = self.checkEqPath(self.eqPathMemCache, pcList2, mem2hash)
                if skipReg and skipMem: continue

            indices = list(range(len(result1)))
            if self.useRPC:
                hit, idset = self.rpc.query_subset(pcList2)
                if hit:
                    self.logger.info(f"RPC hit.")
                    indices = idset

            compatibleID = []
            for id in indices:
                reg1, mem1, pc1 = result1[id]

                pathCond = ast.land(self.preCond + [pc2, pc1])
                if not self.checkRedundant(pathCond): continue
                compatibleID.append(id)

                if not skipReg:
                    if self.modelReuse:
                        for mc in self.regModelCache.get(id):
                            res, model = solve([mc, pc2, reg1 != reg2])
                            if res:
                                self.logger.info(f"Model reuse hit. Path id: {id}.")
                                self.logger.info(f"RESULT: Register Equivalence.")
                                self.regModelCache.hitcnt += 1
                                return False, mc
                        self.regModelCache.misscnt += 1
                    res, model = solve([pc2, pc1, reg1 != reg2])
                    if res:
                        self.logger.info("RESULT: Register Inequivalence.")
                        if self.modelReuse and model != {}:
                            modelConstraint = self.intervalConstraint(model)
                            # modelConstraint = self.modelToConstraint(model)
                            if self.modelGeneralize:
                                modelConstraint = self.intervalGeneralize(modelConstraint, ast.land([pc2, pc1, reg1 != reg2]))
                            self.regModelCache.add(id, modelConstraint)
                        if self.useIPC:
                            self.ineqPathRegCache.put(pcList2, reg2hash)
                        return False, model
                
                if not skipMem:
                    if self.modelReuse:
                        for mc in self.memModelCache.get(id):
                            res, model = solve([mc, pc2, mem1 != mem2])
                            if res:
                                self.logger.info(f"Model reuse hit. Path id: {id}.")
                                self.logger.info(f"RESULT: Memory Equivalence.")
                                self.memModelCache.hitcnt += 1
                                return False, mc
                        self.memModelCache.misscnt += 1
                    res, model = solve([pc2, pc1, mem1 != mem2])
                    if res:
                        self.logger.info("RESULT: Memory Inequivalence.")
                        if self.modelReuse and model != {}:
                            modelConstraint = self.intervalConstraint(model)
                            # modelConstraint = self.modelToConstraint(model)
                            if self.modelGeneralize:
                                modelConstraint = self.intervalGeneralize(modelConstraint, ast.land([pc2, pc1, mem1 != mem2]))
                            self.memModelCache.add(id, modelConstraint)
                        if self.useIPC:
                            self.ineqPathMemCache.put(pcList2, mem2hash)
                        return False, model
            # endfor
            if self.useEPC:
                self.eqPathRegCache.put(pcList2, reg2hash)
                self.eqPathMemCache.put(pcList2, mem2hash)
            if self.useRPC and len(compatibleID) < len(indices):
                self.rpc.put(pcList2, compatibleID)
        # endfor
        if (IMPROPER_CNT := timeoutCnt + oomCnt + unknownCnt)  > 0:
            self.logger.warning(f"Waring: equal result is unsound due to {IMPROPER_CNT} unexpected tasks.")
        self.logger.info("RESULT: Equal.")   
        return True, None

    def check2AsmEquivalence(self, path1, path2, cexPath=None):

        self.timeTracker.clear()
        # self.logger.info(f"==== Using solver {self.getSolver()} ====")
        self.logger.info(f"==== Comparing {path1} and {path2} ====")
        before_symExe_usage = resource.getrusage(resource.RUSAGE_THREAD)
        result_code1 = self.symbolicExecution(path1)
        after_symExe_usage = resource.getrusage(resource.RUSAGE_THREAD)
        self.timeTracker.symExe_usr.append(after_symExe_usage.ru_utime - before_symExe_usage.ru_utime)
        self.timeTracker.symExe_sys.append(after_symExe_usage.ru_stime - before_symExe_usage.ru_stime)

        before_symExe_usage = resource.getrusage(resource.RUSAGE_THREAD)
        result_code2 = self.symbolicExecution(path2)
        after_symExe_usage = resource.getrusage(resource.RUSAGE_THREAD)
        self.timeTracker.symExe_usr.append(after_symExe_usage.ru_utime - before_symExe_usage.ru_utime)
        self.timeTracker.symExe_sys.append(after_symExe_usage.ru_stime - before_symExe_usage.ru_stime)
        
        before_check_usage = resource.getrusage(resource.RUSAGE_THREAD)
        result, model = self.checkResultEquivalence(result_code1, result_code2)
        after_check_usage = resource.getrusage(resource.RUSAGE_THREAD)
        self.timeTracker.eqCheck_usr.append(after_check_usage.ru_utime - before_check_usage.ru_utime)
        self.timeTracker.eqCheck_sys.append(after_check_usage.ru_stime - before_check_usage.ru_stime)

        if cexPath and not result:
            regular_cex = self.postProcess_cex(model, path1, path2)
            self.dumpCexToJson(regular_cex, cexPath)
            self.logger.info(f"==== Dumping counterexample to {cexPath} ====")

        self.timeTracker.show(self.logger)

        if self.useTrivialCache:
            self.logger.info(f"Trivial cache size : {self.trivialCache.size()}")
            self.logger.info(f"Trivial cache hit : {self.trivialCache.hitcnt}")
            self.logger.info(f"Trivial cache miss: {self.trivialCache.misscnt}")
        if self.useRedundantCache:
            self.logger.info(f"Redundant cache size : {self.redundantCache.size()}")
            self.logger.info(f"Redundant cache hit : {self.redundantCache.hitcnt}")
            self.logger.info(f"Redundant cache miss: {self.redundantCache.misscnt}")
        if self.useUnsatCoreCache:
            self.logger.info(f"Unsat core cache size : {self.unsatCoreCache.size()}")
            self.logger.info(f"Unsat core cache hit : {self.unsatCoreCache.hitcnt}")
            self.logger.info(f"Unsat core cache miss: {self.unsatCoreCache.misscnt}")
        if self.useEPC:
            self.logger.info(f"Eq Path Reg cache size : {self.eqPathRegCache.size()}")
            self.logger.info(f"Eq Path Reg cache hit : {self.eqPathRegCache.hitcnt}")
            self.logger.info(f"Eq Path Reg cache miss: {self.eqPathRegCache.misscnt}")
            self.logger.info(f"Eq Path Mem cache size : {self.eqPathMemCache.size()}")
            self.logger.info(f"Eq Path Mem cache hit : {self.eqPathMemCache.hitcnt}")
            self.logger.info(f"Eq Path Mem cache miss: {self.eqPathMemCache.misscnt}")
        if self.useIPC:
            self.logger.info(f"InEq Path Reg cache size : {self.ineqPathRegCache.size()}")
            self.logger.info(f"InEq Path Reg cache hit : {self.ineqPathRegCache.hitcnt}")
            self.logger.info(f"InEq Path Reg cache miss: {self.ineqPathRegCache.misscnt}")
            self.logger.info(f"InEq Path Mem cache size : {self.ineqPathMemCache.size()}")
            self.logger.info(f"InEq Path Mem cache hit : {self.ineqPathMemCache.hitcnt}")
            self.logger.info(f"InEq Path Mem cache miss: {self.ineqPathMemCache.misscnt}")
        if self.useRUC:
            self.logger.info(f"RUC cache size : {self.ruc.size()}")
            self.logger.info(f"RUC cache hit : {self.ruc.hitcnt}")
            self.logger.info(f"RUC cache miss: {self.ruc.misscnt}")
        if self.useRPC:
            self.logger.info(f"RPC cache size : {self.rpc.size()}")
            self.logger.info(f"RPC cache hit : {self.rpc.hitcnt}")
            self.logger.info(f"RPC cache miss: {self.rpc.misscnt}")
        if self.modelReuse:
            self.logger.info(f"Reg Model reuse cache size : {self.regModelCache.size()}")
            self.logger.info(f"Reg Model reuse cache hit : {self.regModelCache.hitcnt}")
            self.logger.info(f"Reg Model reuse cache miss: {self.regModelCache.misscnt}")
            self.logger.info(f"Mem Model reuse cache size : {self.memModelCache.size()}")
            self.logger.info(f"Mem Model reuse cache hit : {self.memModelCache.hitcnt}")
            self.logger.info(f"Mem Model reuse cache miss: {self.memModelCache.misscnt}")
        return result, model
