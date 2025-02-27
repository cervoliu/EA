from checkAArch64_SE_WIP import symbolic_engine
import os
import logging
import time
import sys
from func_timeout import func_timeout, FunctionTimedOut
from enum import Enum, auto
import argparse

parser = argparse.ArgumentParser(description='Experiment settings.')

parser.add_argument('--bound', '-b', type=int, default=4, help='Equivalence checking bound (default: 4)')
parser.add_argument('--smtTimeout', '-st', type=int, default=0, help='SMT timeout in milliseconds (default: 0 -- no timeout)')
parser.add_argument('--perByte', '-pb', action='store_true', help='Check equivalence per byte instead of whole array. (default off)')
parser.add_argument('--retReg', '-rr', type=str, default='x0', help='The name of return register (default x0, example: -rr x1). Note: `-rr None` to skip register Equivalence Check.')
parser.add_argument('--pathProjection', '-pp', action='store_true', help='Enable path projection. (default off). Note: `-pp` requires the solver to be z3.')
parser.add_argument('--trivialCache', '-tc', action='store_true', help='Enable trivial cache. (default off). Note: `-tc` requires the solver to be z3.')
parser.add_argument('--redundantCache', '-rc', action='store_true', help='Enable redundant cache. (default off). Note: `-rc` requires the solver to be z3.')
parser.add_argument('--unsatCoreCache', '-uc', action='store_true', help='Enable unsat core cache. (default off). Note: `-uc` requires the solver to be z3.')
parser.add_argument('--Simplify', '-S', action='store_true', help='Globally enable simplify. (default off). Note: `-S` requires the solver to be z3.')
parser.add_argument('--pathSuffix', '-p', type=str, default='', help='Suffix to append to the log file')

args = parser.parse_args()

global_timeout = 60 # in seconds
log_path = "/home/cervol/EA/experiment/"
# base_path = "/home/cervol/EA/data/smallset/" # Path to our benchmark data
base_path = "/home/cervol/EA/data/newlib-mixed/"
# base_path = "/home/cervol/EA/data/superoptimization/"
if not os.path.exists(log_path):
    os.makedirs(log_path)
timestamp = time.strftime("%Y%m%d-%H%M%S")
saveDir = f"{log_path}/{timestamp}{args.pathSuffix}"
logger = logging.getLogger(__name__)
engine: symbolic_engine = None

def resetEngine(func_name):
    global engine
    engine = symbolic_engine(logger_name=func_name,
                             pathProjection=args.pathProjection,
                             useTrivialCache=args.trivialCache,
                             useRedundantCache=args.redundantCache,
                             useUnsatCoreCache=args.unsatCoreCache)
    if not os.path.exists(f"{saveDir}/{func_name}"):
        os.makedirs(f"{saveDir}/{func_name}")
    logFile = f"{saveDir}/{func_name}/engine.log"
    engine.logger.setLevel(logging.DEBUG)
    engine.logger.addHandler(logging.FileHandler(filename=logFile, mode='w'))
    engine.setSolver("z3")
    engine.setSolverTimeOut(global_timeout * 1000)
    engine.enableStackArray()
    engine.setCheckMode(engine.CHECKMODE.WHOLEMEM)
    engine.setBound(4)
    engine.setSolveMethod(engine.SOLVEMETHOD.EMPTY)

def setLogger():
    logger.setLevel(logging.DEBUG)
    if not os.path.exists(f"{saveDir}"):
        os.makedirs(f"{saveDir}")
    logFile = f"{saveDir}/overall.log"
    logger.addHandler(logging.FileHandler(filename=logFile, mode='w'))
    formatter = logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
    for handler in logger.handlers:
        handler.setFormatter(formatter)

    logger.info("Global timeout: %d seconds", global_timeout)
    logger.info("Data: %s", base_path)
    if args.pathProjection:
        logger.info("Path projection: enabled") 
    if args.trivialCache:
        logger.info("Trivial cache: enabled")
    if args.redundantCache:
        logger.info("Redundant cache: enabled")
    if args.unsatCoreCache:
        logger.info("Unsat core cache: enabled")
    logger.info("Equivalence checking bound: %d", args.bound)

class CheckStatus(Enum):
    EQUIV = auto()
    INEQUIV = auto()
    TIMEOUT = auto()
    ERROR = auto()
class CheckResult:
    def __init__(self, status: CheckStatus, runtime: float = 0.0, message: str = ""):
        self.status = status
        self.runtime = runtime
        self.message = message

    def __str__(self):
        if self.status == CheckStatus.TIMEOUT:
            return "Result: TIMEOUT"
        elif self.status == CheckStatus.ERROR:
            return f"Result: ERROR: {self.message}"
        else:
            return f"Result: status={self.status.name}, runtime={self.runtime}"
        
class CheckResultAggregator:
    def __init__(self):
        self.counts = {status: 0 for status in CheckStatus}
        self.runtimes = []

    def add(self, result: CheckResult):
        self.counts[result.status] += 1
        # Only collect runtime for equivalence checks that completed successfully.
        if result.status in (CheckStatus.EQUIV, CheckStatus.INEQUIV):
            self.runtimes.append(result.runtime)
        # elif result.status == CheckStatus.TIMEOUT:
        #     self.runtimes.append(global_timeout)

    def stats(self):
        if self.runtimes:
            total_runtime = sum(self.runtimes)
            mean_runtime = sum(self.runtimes) / len(self.runtimes)
            median_runtime = sorted(self.runtimes)[len(self.runtimes) // 2]
            min_runtime = min(self.runtimes)
            max_runtime = max(self.runtimes)
        else:
            total_runtime = mean_runtime = median_runtime = min_runtime = max_runtime = 0.0
        return {
            "counts": {status.name: count for status, count in self.counts.items()},
            "total_runtime": total_runtime,
            "mean_runtime": mean_runtime,
            "median_runtime" : median_runtime,
            "min_runtime": min_runtime,
            "max_runtime": max_runtime,
        }

    def __str__(self):
        s = self.stats()
        return (
            f"Counts: {s['counts']}\n"
            f"Total runtime: {s['total_runtime']:.2f} sec, "
            f"Mean runtime: {s['mean_runtime']:.2f} sec, "
            f"Median runtime: {s['median_runtime']:.2f} sec, "
            f"Min runtime: {s['min_runtime']:.2f} sec, "
            f"Max runtime: {s['max_runtime']:.2f} sec"
        )

def checkEquivalence(asmFile1: str, asmFile2: str) -> CheckResult:
    """Wrapper to run the equivalence check."""
    try:
        start = time.time()
        equivalence, _ = func_timeout(global_timeout, engine.check2AsmEquivalence, args=(asmFile1, asmFile2))
        runtime = time.time() - start
        return CheckResult(CheckStatus.EQUIV if equivalence else CheckStatus.INEQUIV, runtime)
    except (FunctionTimedOut, TimeoutError):
        return CheckResult(CheckStatus.TIMEOUT)
    except Exception as e:
        return CheckResult(CheckStatus.ERROR, message=str(e))

if __name__ == "__main__":

    # logger
    setLogger()

    # Get all immediate subdirectories (function names)
    func_dirs = [d for d in os.listdir(base_path)]
    
    for func_name in func_dirs:
        logger.info(f"Checking function {func_name}")
        resetEngine(func_name)

        files = []
        func_path = os.path.join(base_path, func_name)
        # Check each option directory
        for opt in os.listdir(func_path):
            opt_path = os.path.join(func_path, opt)
            asm_file = os.path.join(opt_path, f"{func_name}.s")
            if os.path.exists(asm_file):
                files.append(asm_file)

        func_res = CheckResultAggregator()

        # Ensure the file from the "gcc_o0" option is first in the list
        for idx, file in enumerate(files):
            if os.path.basename(os.path.dirname(file)) == "gcc_o0":
                files[0], files[idx] = files[idx], files[0]
                break

        TotalSolvingTime, TotalSolverCalls = 0, 0

        for i in range(1, len(files)):
            opt_0 = os.path.basename(os.path.dirname(files[0]))
            opt_i = os.path.basename(os.path.dirname(files[i]))
            pair_res = checkEquivalence(files[0], files[i])
            TotalSolverCalls += len(engine.solvingTime)
            TotalSolvingTime += sum(engine.solvingTime)
            func_res.add(pair_res)
            # logger.info(f"Comparing {files[0]} and {files[i]}")
            # logger.info(pair_res)
            engine.logger.info(f"Comparing {opt_0} and {opt_i}")
            engine.logger.info(pair_res)
            if pair_res.status == CheckStatus.TIMEOUT:
                logger.warning(f"Timeout when comparing {opt_0} and {opt_i}")
            elif pair_res.status == CheckStatus.ERROR:
                logger.error(f"Error when comparing {opt_0} and {opt_i}: {pair_res.message}")
            elif pair_res.status == CheckStatus.INEQUIV:
                logger.warning(f"Non-equivalence detected between {opt_0} and {opt_i}")

        logger.info(func_res)
        logger.info(f"Total solving time: {TotalSolvingTime}")
        logger.info(f"Total solver calls: {TotalSolverCalls}")
        if engine.useTrivialCache:
            logger.info(f"trivial Cache hit cnt: {engine.trivialCache.hitcnt}")
            logger.info(f"trivial Cache miss cnt: {engine.trivialCache.misscnt}")
        if engine.useRedundantCache:
            logger.info(f"redundant Cache hit cnt: {engine.redundantCache.hitcnt}")
            logger.info(f"redundant Cache miss cnt: {engine.redundantCache.misscnt}")
        if engine.useUnsatCoreCache:
            logger.info(f"unsatCore Cache hit cnt: {engine.unsatCoreHitCnt}")
            logger.info(f"unsatCore Cache miss cnt: {engine.unsatCoreMissCnt}")
        logger.info("")
        engine.logger.info(func_res)

        # exit(0)
        #TODO: 添加选项，支持单次check开优化选项 但是全部的engine都不同步（为了观察优化是在单次check中还是在regression都有效果）