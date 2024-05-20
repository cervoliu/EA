from triton import *
from functools import reduce
import logging
import time
import re

import sys
# sys.path.append('/home/arm64/Desktop/EA/src/preProcess')
sys.path.append('/home/q1w2e3r4/EA/EA/src/preProcess')
from asm2byte import asmFile2Byte, asmStr2Byte

_ctx = TritonContext(ARCH.AARCH64)

logging.basicConfig(level=logging.DEBUG,
                    format='%(asctime)s [%(levelname)s] %(message)s')

DEF_START_ADDRESS = 0x40000
DEBUG = True

MEM_MODEL_PREFIX = "memory#x"
DEF_MEM_MODEL_PREFIX = "defMem"

def debug_print(mes: str, logger=None):
    if DEBUG:
        if logger:
            logger.info(mes)
        else:
            print(mes)


def loadAsmFile(ctx: TritonContext, path: str, start=DEF_START_ADDRESS, method="keystone"):
    asmByteStr = asmFile2Byte(path=path, method=method)
    if asmByteStr:
        rawBytes = bytes.fromhex(asmByteStr)
        # add ret
        retStatmentBytes = bytes.fromhex(asmStr2Byte("ret", method=method))
        rawBytes += retStatmentBytes
        ctx.EA_setOnlyConcreteMemoryAreaValue(start, rawBytes)
        return
    else:
        print(f"ERROR: `{path}` can not be coverted.")
        sys.exit(-1)


class symbolic_engine:
    class SOLVEMETHOD:
        EMPTY = 0
        MERGE = 1

    memPrefix = "mem"
    addrPrefix = "addr"

    def __init__(self, **args) -> None:
        self.identifier = args.get('logger_name', 'SymboicExecution engine')
        self.solveMethod = args.get('solveMethod', self.SOLVEMETHOD.MERGE)
        self.bound = args.get('bound', 2)
        self.solverTimeout = args.get('sto', 0)
        self.ctx = TritonContext(ARCH.AARCH64)
        self.logger = logging.getLogger(self.identifier)
        self.preCond = []
        # mem record
        self.memSymCnter = 0
        self.read_mem = dict()
        self.write_mem = []
        self.memConstraint = []
        # call back
        self.preCondCallBack = None

    def addPreCondCallback(self, function):
        self.preCondCallBack = function

    def removePreCondCallback(self):
        self.preCondCallBack = None

    def setSolverTimeOut(self, timeout: int):
        self.solverTimeout = timeout

    def getSolverTimeOut(self):
        return self.solverTimeout

    def setSolveMethod(self, method: SOLVEMETHOD):
        self.solveMethod = method

    def getSolveMethod(self):
        return self.solveMethod

    def clearMemCounter(self):
        self.memSymCnter = 0
        self.read_mem.clear()

    def getMemCounter(self):
        return self.memSymCnter

    def incMemCounter(self):
        self.memSymCnter = self.memSymCnter + 1

    def extractMemIndex(self, alias: str):
        match = re.search(r'mem_(\d+)', alias)
        if match:
            return int(match.group(1))
        else:
            return -1  # unmatch

    def readMemCallback(self, ctx: TritonContext, memAccess: MemoryAccess):
        '''Symbolize every referenced mem'''
        # Note: do not re-symbolize memory when it is already symbolized!
        if memAccess.getLeaAst() and not ctx.isMemorySymbolized(memAccess):
            count = self.getAndIncMemCounter()
            memAlias = f'{self.memPrefix}_{count}'
            # addrAlias = f'{self.addrPrefix}_{count}'
            # addrVar = self.ctx.newSymbolicVariable(64, addrAlias)
            self.ctx.symbolizeMemory(memAccess, memAlias)
            debug_print(f"symbolize first read memory {memAccess} with {memAlias}")
            # ast = self.ctx.getAstContext()
            # self.memConstraint.append(ast.variable(addrVar) == memAccess.getLeaAst())
            self.read_mem[memAlias] = memAccess

    def writeMemCallback(self, ctx, memAccess: MemoryAccess, value):
        if memAccess.getLeaAst():
            debug_print(f"collect written memory {memAccess}")
            self.write_mem.append(memAccess)

    def clearMemRecord(self):
        # self.read_mem.clear()
        self.write_mem.clear()
        self.memConstraint.clear()

    def resetAll(self):
        self.clearMemCounter()
        self.clearMemRecord()

    def getAndIncMemCounter(self):
        self.incMemCounter()
        return self.getMemCounter() - 1

    def setSolver(self, solver: SOLVER):
        self.ctx.setSolver(solver)

    def getSolver(self):
        return self.ctx.getSolver()

    def setBound(self, bound: int):
        self.logger.info(f"Set bound to {bound}.")
        self.bound = bound

    def addPreCond(self, preCond):
        self.preCond.append(preCond)

    def loadProgram(self, path, start=DEF_START_ADDRESS):
        loadAsmFile(self.ctx, path, start=start)

    def init_ctxt(self, path):
        """Setup memory and register values."""
        self.loadProgram(path)

    def symbolize_inputs(self, seed: dict):
        """Add symbols in memory/register for seed."""
        self.ctx.reset()
        # self.ctx.addCallback(CALLBACK.GET_CONCRETE_MEMORY_VALUE, self.readMemCallback)
        # self.ctx.addCallback(CALLBACK.SET_CONCRETE_MEMORY_VALUE, self.writeMemCallback)
        self.ctx.setMode(MODE.MEMORY_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)
        # self.ctx.concretizeAllMemory()
        # self.ctx.concretizeAllRegister()
        # self.ctx.concretizeAllMemory()
        # for address, value in list(seed.items()):
        #     self.ctx.setConcreteMemoryValue(address, value)
        #     self.ctx.symbolizeMemory(MemoryAccess(address, CPUSIZE.BYTE))
        #     self.ctx.symbolizeMemory(MemoryAccess(address+1, CPUSIZE.BYTE))

        def symbolize_all_regs():
            for reg in self.ctx.getAllRegisters():
                try:
                    self.ctx.symbolizeRegister(reg, reg.getName())
                except TypeError as e:
                    # print(f"Warning: No symbolic value for {reg.getName()} since it is immutable.")
                    pass
                # end try

        """Seed registers and mems for taken branches."""
        debug_print(f"init seed... Seed: {seed}")
        for k, v in list(seed.items()):
            # if isinstance(k, tuple):
            #     addrStr, size = k
            #     addr = int(addrStr)
            #     val = v
            #     debug_print(f"set memory {hex(addr)} with byte size {size} to {hex(val)}")
            #     memAcess = MemoryAccess(addr, size)
            #     # self.ctx.concretizeMemory(memAcess)
            #     # self.ctx.setConcreteMemoryValue(memAcess, val) 
            #     self.ctx.EA_setOnlyConcreteMemoryValue(memAcess, val)
            #     # debug_print(f"Ismemory {addr} symbolized: {self.ctx.isMemorySymbolized(memAcess)}")
                # self.ctx.symbolizeMemory(memAcess)
            #     # debug_print(f"Ismemory {addr} symbolized: {self.ctx.isMemorySymbolized(memAcess)}")
            #     # if not self.ctx.isMemorySymbolized(memAcess):
            #         # self.ctx.symbolizeMemory(memAcess)
            #         # symbolize_all_regs()               
            # if isinstance(k, str) and k.startswith("mem"):
            #     memAccess = self.read_mem[k]
            #     # self.ctx.symbolizeMemory(memAccess, k)
            #     self.ctx.setConcreteMemoryValue(memAccess, v, False) 
            if isinstance(k, str) and k.startswith(MEM_MODEL_PREFIX):                
                k = k.replace(MEM_MODEL_PREFIX, "0x")
                address = int(k, 16)
                value = v
                debug_print(f"set mem {k} to {hex(v)}")
                self.ctx.EA_setOnlyConcreteMemoryValue(MemoryAccess(address, CPUSIZE.BYTE), value)
                debug_print(f"setting the address {hex(address)} to byte {hex(v)}")
            elif isinstance(k, str) and k.startswith(DEF_MEM_MODEL_PREFIX):
                self.ctx.EA_setDefaultMemoryValue(v)
                debug_print(f"setting the default memvalue to {hex(v)}")
            else:   # register, note: isInstance(k, Register) is an error due to wrong api
                self.ctx.setConcreteRegisterValue(k, v)
                debug_print(f"set register {k} to {hex(v)}")
                # self.ctx.symbolizeRegister(k, k.getName())
        # endfor
        # for k, v in list(seed.items()):
        #     if isinstance(k, str):
        #         if k.startswith("mem"):
        #             index = self.extractMemIndex(k)
        #             addr = f"{self.addrPrefix}_{index}"
        #             if addr in seed:
        #                 addr_val = seed[addr]
        #                 memAccess = self.read_mem[k]
        #                 self.ctx.setConcreteMemoryValue(MemoryAccess(addr_val, memAccess.getSize()), v)
        #                 debug_print(f"set memory {hex(addr_val)} with byte size {memAccess.getSize()} to {hex(v)}")
        #         # endif
        #     else:   # register, note: isInstance(k, Register) is an error due to wrong api
        #         self.ctx.setConcreteRegisterValue(k, v)
        #         debug_print(f"set register {k} to {hex(v)}")

        # for reg, value in list(seed.items()):
        #     self.ctx.setConcreteRegisterValue(reg, value)

        """Symbolize all registers."""
        symbolize_all_regs()

        # add preCond?
        if not self.preCond and self.preCondCallBack:
            self.addPreCond(self.preCondCallBack(self.ctx))

    def seed_emulate(self, pc=DEF_START_ADDRESS):
        """Emulate one run, return (x0_expr, [(addr.ast, value.ast)], path_condition)."""
        bound_record = dict()

        while pc:
            bound_record[pc] = bound_record.get(pc, 0) + 1
            if bound_record[pc] > self.bound:
                self.logger.warning(f"address {hex(pc)} reaches bound {self.bound}")
                return None

            opcode = self.ctx.getConcreteMemoryAreaValue(pc, 4)
            instruction = Instruction(pc, opcode)
            # ---- symbolize and record memory cells for initial access 
            # self.ctx.disassembly(instruction)
            # # # print(instruction)
            # self.ctx.buildSemantics(instruction)
            # if instruction.isMemoryRead():
            #     loadAccesses = instruction.getLoadAccess()
            #     for memAccess, valueAst in loadAccesses:
            #         if not self.ctx.isMemorySymbolized(memAccess):
            #             count = self.getAndIncMemCounter()
            #             memAlias = f'mem_{count}'
            #             addrAlias = f'addr_{count}'
            #             self.ctx.symbolizeMemory(memAccess, memAlias)
            #             if DEBUG:
            #                 print(f"symbolize first read memory {memAccess} with {memAlias}")
            #             read_mem.append((memAlias, memAccess))
            #     pass
            # if instruction.isMemoryWrite():
            #     # no need to symbolize, since the value is fixed
            #     # yet need to record the access
            #     storeAccesses = instruction.getStoreAccess()
            #     for memAccess, valueAst in storeAccesses:
            #         if not self.ctx.isMemorySymbolized(memAccess):
            #             if DEBUG:
            #                 print(f"collect written memory {memAccess}")
            #             write_mem.append(memAccess)
            #             # count = len(mem_record)
            #             # memAlias = f'mem_{count}'
            #             # self.ctx.symbolizeMemory(memAccess, memAlias)
            #             # print(f"symbolize memory {memAccess} with {memAlias}")
            #             # write_mem.append((memAlias, memAccess))
            #     pass
            # ----
            self.ctx.processing(instruction)
            pc = self.ctx.getConcreteRegisterValue(self.ctx.registers.pc)
        # endwhile
        # register x0
        x0_expr = self.ctx.getSymbolicRegister(self.ctx.registers.x0)
        pathCondition = self.ctx.getPathPredicate()
        # process written mem, (addrAst, valueAst)
        # mem4Cmp = []
        # for memAccess in self.write_mem:
        #     mem4Cmp.append((memAccess.getLeaAst(), self.ctx.getMemoryAst(memAccess)) )
        mem_expr = self.ctx.EA_getMemoryArrayAst()
        # mem_expr = x0_expr.getAst()
        
        return x0_expr.getAst(), mem_expr, pathCondition

    def new_inputs(self, visitedBranches: set):
        """Look for another branching using current constraints found."""
        astCtxt = self.ctx.getAstContext()

        # Set of new inputs
        inputs = list()

        # Get path constraints from the last execution
        pco = self.ctx.getPathConstraints()

        # We start with any input. T (Top)
        previousConstraints = astCtxt.equal(astCtxt.bvtrue(), astCtxt.bvtrue())

        # auxilary fuc
        def extractSinglePath(d):
            return {k: v for k, v in d.items() if k != 'constraint' and k != 'isTaken'}

        def extractPath(branches: list) -> list:
            return [extractSinglePath(d) for d in branches]

        def path2Immutable(path):
            return tuple([tuple(d.items()) for d in path])

        # Go through the path constraints
        pathRecord = []
        # print("pcl:")
        # for pc in list(pco):
        #     print(pc.getBranchConstraints())
        # print("----")

        for pc in pco:
            # If there is a condition
            if pc.isMultipleBranches():
                # Get all branches
                branches = pc.getBranchConstraints()
                for branch in branches:
                    # Get the constraint of the branch which has been not taken
                    if not branch['isTaken']:
                        # recall that isTaken <--> last execute took this path(cond)
                        # ==== find if has been visited
                        # TODO: this is 2n * 2n, need to reduce to n * n
                        # thisBranch = extractSinglePath(branch)
                        # pathRecord.append(thisBranch)
                        # immutable = path2Immutable(pathRecord)
                        # if immutable in visitedBranches:
                        #     pathRecord.pop()
                        #     continue
                        # else:
                        #     pathRecord.pop()
                        # ====
                        # Ask for a model
                        # constraint = astCtxt.land([previousConstraints, branch['constraint']])
                        constraint = astCtxt.land(
                            [previousConstraints, branch['constraint']] + self.memConstraint + self.preCond)
                        # TODO: memConstraint have never been assigned?
                        # TODO: if assigned, it should be updated in for-loop, rather than invariant

                        # seed2branch begins
                        constraint_hash = constraint.getHash()
                        if constraint_hash in visitedBranches:  # if we have visited this cond
                            continue
                        else:
                            visitedBranches.add(constraint_hash)
                        # seed2branch ends
                        debug_print(f"Asking seed constraint {constraint}...")
                        models = self.ctx.getModel(constraint)
                        debug_print(f"Done seed model solving... Model: {models}")
                        # seed = dict()
                        # for k, v in list(models.items()):
                        #     # Get the symbolic variable assigned to the model
                        #     # Save the new input as seed.
                        #     symVar = self.ctx.getSymbolicVariable(k)
                        #     if symVar.getType() == SYMBOLIC.REGISTER_VARIABLE: 
                        #         # Register case
                        #         seed.update({self.ctx.getRegister(symVar.getOrigin()): v.getValue()})
                        #     else:
                        #         # Mem case
                        #         # Question: is it meaningless to symbolize the memvalue when index is arbitrary?

                        #         pass
                        #         # seed.update({symVar.getOrigin(): v.getValue()})
                        seed = dict()
                        for k, v in list(models.items()):
                            # Get the symbolic variable assigned to the model
                            # Save the new input as seed.
                            try:
                                symVar = self.ctx.getSymbolicVariable(k)
                                if symVar.getType() == SYMBOLIC.REGISTER_VARIABLE:
                                    # Register case
                                    seed.update({self.ctx.getRegister(symVar.getOrigin()): v.getValue()})
                                else:
                                    # Mem case
                                    # Question: is it meaningless to symbolize the memvalue when index is arbitrary?
                                    # IMPORTANT: Question2: when mem_{index} is not equal for every execution, how to judge the two seeds are `equal`?
                                    # # Answer: based on astCtxt.land([previousConstraints, branch['constraint']])?
                                    seed.update({symVar.getAlias(): v.getValue()})
                                    pass
                                    # seed.update({symVar.getOrigin(): v.getValue()})
                            except TypeError as e:
                                seed.update({v.getVariable().getAlias(): v.getValue()})
                                # self.logger.warning(f"Error when parsing seed {k}. Ignoring this value. Model:{models}. Message: {e}.")
                        # endfor
                        # regular seed
                        # regularSeed = dict()
                        # for k, v in list(seed.items()):
                        #     if isinstance(k, str) and k.startswith("mem"):
                        #         # index = self.extractMemIndex(k)
                        #         # addr = f"{self.addrPrefix}_{index}"
                        #         # if addr in seed:
                        #         #     addr_val = seed[addr]
                        #         memAccess = self.read_mem[k]
                        #         addr_val = memAccess.getAddress()
                        #         regularSeed[(str(addr_val), memAccess.getSize())] = v
                        #         # endif
                        #     elif not isinstance(k, str):    
                        #         regularSeed[k] = v
                        # # endfor
                        # seed = regularSeed
                        if seed:
                            inputs.append(seed)
                    # =====
                    # else:
                    #     thisBranch = extractSinglePath(branch)
                    #     pathRecord.append(thisBranch)
                    #     immutable = path2Immutable(pathRecord)
                    #     visitedBranches.add(immutable)
                    # endif
                # endfor

            # Update the previous constraints with true branch to keep a good path.
            previousConstraints = astCtxt.land([previousConstraints, pc.getTakenPredicate()])
            # Path record

        # Clear the path constraints to be clean at the next execution.
        self.ctx.clearPathConstraints()
        # Clear memRecord for next execution
        self.clearMemRecord()

        return inputs

    def symbolicExecution(self, path, entry=DEF_START_ADDRESS):
        execution_cnt = 0
        """Found every seed so that every branch will be taken."""
        # self.ctx.reset()

        # We start the execution with a random value where x0 is 0x50000.
        generatedInput = list()
        worklist = list([{self.ctx.registers.x0: 0x50000}])

        # visited branches
        # up to now, we use hashvalue of path constraint to indicate the branch
        visitedBranches = set()

        # result
        result = []

        while worklist:
            # Take the first seed
            seed = worklist[0]
            del worklist[0]

            execution_cnt += 1
            print(f"---------- Execution {execution_cnt} starts, seed = {seed} ----------")

            # Symbolize inputs
            self.symbolize_inputs(seed)

            # Init context memory
            self.init_ctxt(path)

            # Emulate
            retVal = self.seed_emulate(entry)
            if retVal is not None:
                result.append(retVal)
            else:
                self.logger.warning("---- Encountering execution bound. Early stopping... ----")
                # return result

            generatedInput += [dict(seed)]
            print(f"---------- Execution {execution_cnt} ends ----------")

            ### seed2branch delete begins
            # newInputs = self.new_inputs(visitedBranches)
            # # for inputs in newInputs:
            # #     worklist += [dict(inputs)]
            # for inputs in newInputs:
            #     if inputs not in generatedInput and inputs not in worklist:
            #         # note: not working for mem symbol
            #         worklist += [dict(inputs)]

            # so now we use constraints to indicate visited (instead of inputs)
            newInputs = self.new_inputs(visitedBranches)
            for inputs in newInputs:
                worklist += [dict(inputs)]
            print("")
            ### seed2branch delete ends

        debug_print(f"===== Done symbolic execution. Visited Pathes: {visitedBranches}")
        print("generatedInput:", generatedInput)
        print("visited cond cnt:", len(visitedBranches))
        return result

    def checkResultEquivalence(self, result1, result2):
        """Check equivalence of two execution result."""
        if not result1:
            self.logger.warning("---- No execution result for file1. ----")

        if not result2:
            self.logger.warning("---- No execution result for file2. ----")

        ast = self.ctx.getAstContext()
        if self.solveMethod == "merge":
            self.logger.info("Using merge strategy to check equivalence.")

            # try merge
            def mergeVal(v1, v2):
                val1, mem1, pc1 = v1
                val2, mem2, pc2 = v2
                return ast.ite(pc1, val1, val2), [], ast.lor([pc1, pc2])

            # merge everything -> benifit proving, decrease cex finding
            register1 = [reduce(mergeVal, result1)]
            register2 = [reduce(mergeVal, result2)]
        else:
            register1 = result1
            register2 = result2
        # endif

        self.logger.info("Checking register equivalence.")
        # # res: register value, path constriant
        # x0_originVar = self.ctx.getSymbolicVariable(self.ctx.registers.x0.getName())
        # x0 = self.ctx.getSymbolicExpression(x0_originVar.getId()).getAst()
        # self.addPreCond(x0 >= DEF_START_ADDRESS + 0x10000)
        self.logger.info(f"Path count of the first program: {len(register1)}")
        self.logger.info(f"Path count of the second program: {len(register2)}")

        timeoutCnt = 0

        def solve(constraint):
            debug_print(f"Solving: {constraint}", logger=self.logger)
            model, status, solvingTime = self.ctx.getModel(constraint, status=True, timeout=self.solverTimeout)
            self.logger.info(f"Smt solver solving Time: {solvingTime}ms. SAT Status: {status}.")
            if status == SOLVER_STATE.SAT:
                if not model:
                    self.logger.info("Any value can result in inequality.")
                else:
                    self.logger.info(f"Counterexample: {model}.")
                # endif
                self.logger.info("RESULT: Inequal.")
                return True, model
            elif status == SOLVER_STATE.TIMEOUT:
                self.logger.warning(f"Timeout for this solving task. Equivalence is therefore unsound.")
                global timeoutCnt
                timeoutCnt += 1
            return False, None

        for res1 in register1:
            for res2 in register2:
                res1Value, mem4Cmp1, pathCond1 = res1
                res2Value, mem4Cmp2, pathCond2 = res2
                # (preCond && path1 && path2) && (resV1 != resV2)
                # constraint = ast.land([res1Value != res2Value, ast.land([pathCond1, pathCond2] + self.preCond)] )
                constraint = ast.land([res1Value != res2Value, pathCond1, pathCond2] + self.preCond)
                # constraint = (not (pathCond1 and pathCond2)) or ()
                res, model = solve(constraint)
                if res:
                    self.logger.info("Register Inequivalence.")
                    return False, model
            # endfor
        # endfor
        self.logger.info("Checking memory equivalence.")
        for res1 in result1:
            for res2 in result2:
                res1Value, mem4Cmp1, pathCond1 = res1
                res2Value, mem4Cmp2, pathCond2 = res2
                # (preCond + addr1 == addr2 && path1 && path2) && (resV1 != resV2)
                # for addr1, val1 in mem4Cmp1:
                #     for addr2, val2 in mem4Cmp2:
                #         constraint = ast.land([val1 != val2, pathCond1, pathCond2, addr1 == addr2] + self.preCond)
                #         res, model = solve(constraint)
                #         if res:
                #             return False, model
                # endfor
                constraint = ast.land([pathCond1, pathCond2, mem4Cmp1 != mem4Cmp2] + self.preCond)
                res, model = solve(constraint)
                if res:
                    self.logger.info("Memory Inequivalence.")
                    return False, model
            # endfor
        # endfor
        if timeoutCnt > 0:
            self.logger.warning(f"Waring: equal result is unsound due to {timeoutCnt} timeout tasks.")
        self.logger.info("RESULT: Equal.")
        return True, None

    def check2AsmEquivalence(self, path1, path2, pc=DEF_START_ADDRESS):
        self.resetAll()
        # self.logger.info(f"==== Using solver {self.getSolver()} ====")
        self.logger.info(f"==== Comparing {path1} and {path2} ====")
        start = time.time()
        self.logger.info(f"==== Concolic executing {path1} ====")
        result_code1 = self.symbolicExecution(path1, pc)
        self.resetAll()
        self.logger.info(f"==== Concolic executing {path2} ====")
        result_code2 = self.symbolicExecution(path2, pc)
        check_result = self.checkResultEquivalence(result_code1, result_code2)
        end = time.time()
        runningTimtStr = f"Running time: {time.strftime('%H:%M:%S', time.gmtime(end - start))}."
        self.logger.info(runningTimtStr)
        return check_result


def simbolicExecution(engine: symbolic_engine, path: str, pc=DEF_START_ADDRESS):
    return engine.symbolicExecution(path, pc)


def checkEquivalence(path1, path2):
    # print(f"==== Comparing {path1} and {path2} ====")
    engine = symbolic_engine()
    engine.check2AsmEquivalence(path1, path2)
    # print(f"==== Emulating {path1} ====")
    # x0_code1 = simbolicExecution(engine, path1)
    # # print(engine.ctx.liftToSMT(x0_code1[0]))
    # # print(f"==== Emulating {path2} ====")
    # x0_code2 = simbolicExecution(engine, path2)
    # engine.checkResultEquivalence(x0_code1, x0_code2)
    # print(engine.ctx.liftToSMT(x0_code2[0]))
    # constraint = (x0_code1[0].getAst() != x0_code2[0].getAst())
    # model, status, solvingTime = engine.ctx.getModel(constraint, status=True, timeout=0)
    # if not status:
    #     print("RESULT: Equal.")
    # else:
    #     print("RESULT: Inequal.")
    #     if not model:
    #         print("Any value can result in inequality.")
    #     else:
    #         print(f"Counterexample: {model}.")
    # # endif
    # print(f"Solving Time: {solvingTime}ms.")


if __name__ == "__main__":
    # print("---- InEq Test. ----")
    engine = symbolic_engine(bound=2, solveMethod=symbolic_engine.SOLVEMETHOD.MERGE)
    # """InEq"""
    # print("---- InEq Test. ----")
    # prefix = "/home/arm64/Desktop/EA/data/inEqTests"
    # # asmFile1 = f"{prefix}/p7.s"
    # # asmFile2 = f"{prefix}/p7_add1.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # ineq2
    # asmFile1 = f"{prefix}/p13_add1.s"
    # asmFile2 = f"{prefix}/p13.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # ineq2
    # # asmFile1 = f"{prefix}/p23_del1.s"
    # # asmFile2 = f"{prefix}/p23.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # ineq2
    # # asmFile1 = f"{prefix}/p25_change1.s"
    # # asmFile2 = f"{prefix}/p25.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)

    # print("---- Eq Test. ----")
    # """Eq"""
    # # p21
    # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # asmFile1 = f"{prefix}/p21_cycle_64_asplos13.s"
    # asmFile2 = f"{prefix}/p21_cycle_64.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # p25
    # # asmFile1 = f"{prefix}/p25_eor.s"
    # # asmFile2 = f"{prefix}/p25_modify.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # jmp contained
    # # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # # asmFile1 = f"{prefix}/b.s"
    # # asmFile2 = f"{prefix}/b_res.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # # csel
    # # asmFile1 = f"{prefix}/csel_b.s"
    # # asmFile2 = f"{prefix}/csel.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # p10
    # # asmFile1 = f"{prefix}/p10_add1.s"
    # # asmFile2 = f"{prefix}/p10_eq_64.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # p13
    # # asmFile1 = f"{prefix}/p13_add1.s"
    # # asmFile2 = f"{prefix}/p13.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # loop
    # engine.setBound(4)
    # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # asmFile1 = f"{prefix}/loop.s"
    # asmFile2 = f"{prefix}/loop.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # p23
    # # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # # asmFile1 = f"{prefix}/p23 _add1.s"
    # # asmFile2 = f"{prefix}/p23.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)

    print("---- Memory Test. ----")
    engine.setBound(4)

    # """Mem Test"""

    prefix = "/home/arm64/Desktop/EA/data/memoryTests"


    def cb(ctx: TritonContext):
        # res: register value, path constriant
        x0_originVar = ctx.getSymbolicVariable(ctx.registers.x0.getName())
        x0 = ctx.getSymbolicExpression(x0_originVar.getId()).getAst()
        return x0 == DEF_START_ADDRESS + 0x10000


    engine.addPreCondCallback(cb)
    engine.setSolveMethod(engine.SOLVEMETHOD.EMPTY)
    # arraySum
    asmFile1 = f"{prefix}/sumArray.s"
    asmFile2 = f"{prefix}/sumArray_inEq.s"
    engine.check2AsmEquivalence(asmFile1, asmFile2)
    # engine.setBound(6400)
    # strlen
    # asmFile1 = f"{prefix}/strlen.s"
    # asmFile2 = f"{prefix}/strlen_ident.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # engine.removePreCondCallback()
    # asmFile1 = f"{prefix}/strlen.s"
    # asmFile2 = f"{prefix}/strlen_ident_inEq1.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # engine.removePreCondCallback()
    # asmFile1 = f"{prefix}/strlen.s"
    # asmFile2 = f"{prefix}/strlen_ident_inEq2.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # engine.removePreCondCallback()

    # print("---- Tmp Test. ----")
    # """tmp Test"""
    # prefix = "/home/arm64/Desktop/EA/data/tmpTests"
    # # arraySum
    # asmFile1 = f"{prefix}/tmp1.s"
    # asmFile2 = f"{prefix}/tmp2.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
