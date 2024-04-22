from triton import *
from functools import reduce
import logging
import time

import sys
sys.path.append('/home/arm64/Desktop/EA/src/preProcess')
from asm2byte import asmFile2Byte, asmStr2Byte

_ctx = TritonContext(ARCH.AARCH64)

logging.basicConfig(level=logging.DEBUG,
                    format='%(asctime)s [%(levelname)s] %(message)s')
DEF_START_ADDRESS = 0x40000

def loadAsmFile(ctx: TritonContext, path: str, start=DEF_START_ADDRESS, method="keystone"):
    asmByteStr = asmFile2Byte(path=path, method=method)
    if asmByteStr:
        rawBytes = bytes.fromhex(asmByteStr)
        # add ret
        retStatmentBytes = bytes.fromhex(asmStr2Byte("ret", method))
        rawBytes += retStatmentBytes
        ctx.setConcreteMemoryAreaValue(start, rawBytes)
        return
    else:
        print(f"ERROR: `{path}` can not be coverted to basic block.")
        sys.exit(-1)

class symbolic_engine:
    def __init__(self, **args) -> None:
        self.identifier = args.get('logger_name', 'SymboicExecution engine')
        self.solveMethod = args.get('solveMethod', 'merge')
        self.bound = args.get('bound', 2)
        self.ctx = TritonContext(ARCH.AARCH64)
        self.logger = logging.getLogger(self.identifier)
    
    def loadProgram(self, path, start=DEF_START_ADDRESS):
        loadAsmFile(self.ctx, path, start=start)
        

    def init_ctxt(self, path):
        """Setup memory and register values."""
        self.loadProgram(path)

    def symbolize_inputs(self, seed):
        """Add symbols in memory/register for seed."""
        self.ctx.reset()
        # self.ctx.concretizeAllRegister()
        # self.ctx.concretizeAllMemory()
        # for address, value in list(seed.items()):
        #     self.ctx.setConcreteMemoryValue(address, value)
        #     self.ctx.symbolizeMemory(MemoryAccess(address, CPUSIZE.BYTE))
        #     self.ctx.symbolizeMemory(MemoryAccess(address+1, CPUSIZE.BYTE))
        
        """Seed registers for taken branches."""
        for reg, value in list(seed.items()):
            self.ctx.setConcreteRegisterValue(reg, value)

        """Symbolize all registers."""
        for reg in self.ctx.getAllRegisters():
            try:
                self.ctx.symbolizeRegister(reg, reg.getName())
            except TypeError as e:
                # print(f"Warning: No symbolic value for {reg.getName()} since it is immutable.")
                pass
            # end try
            # print(reg)

    def seed_emulate(self, pc=DEF_START_ADDRESS):
        """Emulate one run, return (x0_expr, path_condition)."""
        bound_record = dict()
        while pc:
            bound_record[pc] = bound_record.get(pc, 0) + 1
            if bound_record[pc] > self.bound:
                return None, None

            opcode = self.ctx.getConcreteMemoryAreaValue(pc, 4)
            instruction = Instruction(pc, opcode)
            self.ctx.processing(instruction)
            pc = self.ctx.getConcreteRegisterValue(self.ctx.registers.pc)
        # endwhile
        x0_expr = self.ctx.getSymbolicRegister(self.ctx.registers.x0)
        pathCondition = self.ctx.getPathPredicate()
        return x0_expr.getAst(), pathCondition

    def new_inputs(self):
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
                        # Ask for a model
                        models = self.ctx.getModel(astCtxt.land([previousConstraints, branch['constraint']]))
                        seed = dict()
                        for k, v in list(models.items()):
                            # Get the symbolic variable assigned to the model
                            symVar = self.ctx.getSymbolicVariable(k)
                            # Save the new input as seed.
                            # seed.update({symVar.getOrigin(): v.getValue()})
                            # Register case
                            seed.update({self.ctx.getRegister(symVar.getOrigin()): v.getValue()})
                        if seed:
                            inputs.append(seed)

            # Update the previous constraints with true branch to keep a good
            # path.
            previousConstraints = astCtxt.land([previousConstraints, pc.getTakenPredicate()])

        # Clear the path constraints to be clean at the next execution.
        self.ctx.clearPathConstraints()

        return inputs

    def symbolicExecution(self, path, entry=DEF_START_ADDRESS):
        """Found every seed so that every branch will be taken."""
        # self.ctx.reset()
        

        # We start the execution with a random value where x0 is 0.
        generatedInput = list()
        worklist = list([{self.ctx.registers.x0: 0}])

        # result
        result = []

        while worklist:
            # Take the first seed
            seed = worklist[0]

            # Symbolize inputs
            self.symbolize_inputs(seed)

            # Init context memory
            self.init_ctxt(path)

            # Emulate
            retVal = self.seed_emulate(entry)
            if retVal[0]:
                result.append(retVal)
            else:
                self.logger.warning("---- Encountering execution bound. Early stopping... ----")
                # return result

            generatedInput += [dict(seed)]
            del worklist[0]

            newInputs = self.new_inputs()
            for inputs in newInputs:
                if inputs not in generatedInput and inputs not in worklist:
                    worklist += [dict(inputs)]

        return result

    def checkResultEquivalence(self, result1, result2):
        """Check equivalence of two execution result."""
        if not result1:
            self.logger.warning("---- No execution result for file1. ----")
        
        if not result2:
            self.logger.warning("---- No execution result for file2. ----")

        if self.solveMethod == "merge":
            self.logger.info("Using merge strategy to check equivalence.")
            # try merge
            ast = self.ctx.getAstContext()
            def mergeVal(v1, v2):
                val1, pc1 = v1
                val2, pc2 = v2
                return  ast.ite(pc1, val1, val2), ast.lor([pc1, pc2])
            # merge everything -> benifit proving, decrease cex finding
            result1 = [reduce(mergeVal, result1)]
            result2 = [reduce(mergeVal, result2)]

        # res: register value, path constriant
        for res1 in result1:
            for res2 in result2:
                res1Value, pathCond1 = res1
                res2Value, pathCond2 = res2
                # (path1 && path2) ==> (resV1 != resV2)
                constraint = ast.land([res1Value != res2Value, ast.land([pathCond1, pathCond2])] )
                # constraint = (not (pathCond1 and pathCond2)) or ()
                model, status, solvingTime = self.ctx.getModel(constraint, status=True, timeout=0)
                self.logger.info(f"Smt solver solving Time: {solvingTime}ms.")
                if status:
                    if not model:
                        self.logger.info("Any value can result in inequality.")
                    else:
                        self.logger.info(f"Counterexample: {model}.")
                    # endif
                    self.logger.info("RESULT: Inequal.")
                    return False, model
            # endfor
        # endfor
        self.logger.info("RESULT: Equal.")   
        return True, None

    def check2AsmEquivalence(self, path1, path2, pc=DEF_START_ADDRESS):
        self.logger.info(f"==== Comparing {path1} and {path2} ====")
        start = time.time()
        x0_code1 = self.symbolicExecution(path1, pc)
        x0_code2 = self.symbolicExecution(path2, pc)
        result = self.checkResultEquivalence(x0_code1, x0_code2)
        end = time.time()
        runningTimtStr = f"Running time: {time.strftime('%H:%M:%S', time.gmtime(end-start))}."
        self.logger.info(runningTimtStr)
        return result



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
    engine = symbolic_engine(bound=4, solveMethod='merge')
    print("---- InEq Test. ----")
    """InEq"""
    prefix = "/home/arm64/Desktop/EA/data/inEqTests"
    # asmFile1 = f"{prefix}/p7.s"
    # asmFile2 = f"{prefix}/p7_add1.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # ineq2
    asmFile1 = f"{prefix}/p13_add1.s"
    asmFile2 = f"{prefix}/p13.s"
    engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # ineq2
    # asmFile1 = f"{prefix}/p23_del1.s"
    # asmFile2 = f"{prefix}/p23.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # ineq2
    # asmFile1 = f"{prefix}/p25_change1.s"
    # asmFile2 = f"{prefix}/p25.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    
    # print("---- Eq Test. ----")
    # """Eq"""
    # # p21
    # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # asmFile1 = f"{prefix}/p21_cycle_64_asplos13.s"
    # asmFile2 = f"{prefix}/p21_cycle_64.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # p25
    # asmFile1 = f"{prefix}/p25_eor.s"
    # asmFile2 = f"{prefix}/p25_modify.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # jmp contained
    # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # asmFile1 = f"{prefix}/b.s"
    # asmFile2 = f"{prefix}/b_res.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # csel
    # asmFile1 = f"{prefix}/csel_b.s"
    # asmFile2 = f"{prefix}/csel.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # p10
    # asmFile1 = f"{prefix}/p10_add1.s"
    # asmFile2 = f"{prefix}/p10_eq_64.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # p13
    # asmFile1 = f"{prefix}/p13_add1.s"
    # asmFile2 = f"{prefix}/p13.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # loop
    # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # asmFile1 = f"{prefix}/loop.s"
    # asmFile2 = f"{prefix}/loop.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # p23
    # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # asmFile1 = f"{prefix}/p23 _add1.s"
    # asmFile2 = f"{prefix}/p23.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)

    # # print("---- Memory Test. ----")
    # # """Mem Test"""
    # # prefix = "/home/arm64/Desktop/EA/data/memoryTests"
    # # # arraySum
    # # asmFile1 = f"{prefix}/sumArray.s"
    # # asmFile2 = f"{prefix}/sumArray_ident.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)


    print("---- Tmp Test. ----")
    """Mem Test"""
    prefix = "/home/arm64/Desktop/EA/data/tmpTests"
    # arraySum
    asmFile1 = f"{prefix}/tmp1.s"
    asmFile2 = f"{prefix}/tmp2.s"
    engine.check2AsmEquivalence(asmFile1, asmFile2)
    