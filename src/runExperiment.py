from checkAArch64_SE_WIP import symbolic_engine
import os
import logging
import time
import signal
import sys
import multiprocessing
from multiprocessing import Process, Queue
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

args = parser.parse_args()

global_timeout = 120 # in seconds
log_path = "/home/cervol/EA/experiment/"
# base_path = "/home/cervol/data/newlib-mixed/" # Path to our benchmark data
base_path = "/home/cervol/EA/data/smallset/"
if not os.path.exists(log_path):
    os.makedirs(log_path)
timestamp = time.strftime("%Y%m%d-%H%M%S")
logger = logging.getLogger(__name__)
engine : symbolic_engine = None

def sigint_handler(signum, frame):
    """Handle SIGINT by cleaning up child processes"""
    logger.info("Received SIGINT. Cleaning up...")
    # Terminate any running child process
    for child in multiprocessing.active_children():
        child.terminate()
        child.join()
    sys.exit(0)

signal.signal(signal.SIGINT, sigint_handler)

def resetEngine(func_name):
    global engine
    engine = symbolic_engine(logger_name=func_name,
                             pathProjection=args.pathProjection,
                             useTrivialCache=args.trivialCache,
                             useRedundantCache=args.redundantCache,
                             useUnsatCoreCache=args.unsatCoreCache)
    if not os.path.exists(f"{log_path}/{timestamp}/{func_name}"):
        os.makedirs(f"{log_path}/{timestamp}/{func_name}")
    logFile = f"{log_path}/{timestamp}/{func_name}/engine.log"
    engine.logger.setLevel(logging.DEBUG)
    engine.logger.addHandler(logging.FileHandler(filename=logFile, mode='w'))
    engine.setSolver("z3")
    engine.setSolverTimeOut(global_timeout * 1000)
    engine.enableStackArray()
    engine.setCheckMode(engine.CHECKMODE.WHOLEMEM)
    engine.setBound(4)
    engine.setSolveMethod(engine.SOLVEMETHOD.MERGE_REG)

def setLogger():
    logger.setLevel(logging.DEBUG)
    if not os.path.exists(f"{log_path}/{timestamp}"):
        os.makedirs(f"{log_path}/{timestamp}")
    logFile = f"{log_path}/{timestamp}/overall.log"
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

def check2AsmEquivalence(asmFile1, asmFile2, queue):
    """Wrapper to run the equivalence check.
    record running time and send the result via a queue."""
    try:
        start = time.time()
        equivalence, _ = engine.check2AsmEquivalence(asmFile1, asmFile2)
        runtime = time.time() - start
        queue.put((True, equivalence, runtime))  # Successfully completed
    except Exception as e:
        queue.put((False, str(e), None))  # Encountered an error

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
        elif result.status == CheckStatus.TIMEOUT:
            self.runtimes.append(global_timeout)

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

def checkEquivalence(asmFile1 : str, asmFile2 : str) -> CheckResult:
    """Check the equivalence of two assembly files."""
    queue = Queue()
    p = Process(target=check2AsmEquivalence, args=(asmFile1, asmFile2, queue))
    p.start()
    p.join(timeout=global_timeout)
    if p.is_alive(): # timeout
        p.terminate()
        p.join()
        return CheckResult(CheckStatus.TIMEOUT)
    else:
        success, result, runtime = queue.get()
        if success: # successfully completed
            if result:
                return CheckResult(CheckStatus.EQUIV, runtime)
            else:
                return CheckResult(CheckStatus.INEQUIV, runtime)
        else: # encountered an error
            return CheckResult(CheckStatus.ERROR, message=result)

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

        for i in range(1, len(files)):
            opt_0 = os.path.basename(os.path.dirname(files[0]))
            opt_i = os.path.basename(os.path.dirname(files[i]))
            pair_res = checkEquivalence(files[0], files[i])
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

        # for i in range(0, len(files)):
        #     timeoutFlag = False
        #     for j in range(i+1, len(files)):
        #         pair_res = checkEquivalence(files[i], files[j])
        #         func_res.add(pair_res)
        #         logger.info(f"Comparing {files[i]} and {files[j]}")
        #         logger.info(pair_res)

        #         if pair_res.status == CheckStatus.TIMEOUT:
        #             timeoutFlag = True
        #             break
        #     if timeoutFlag: break
        logger.info(func_res)
        if engine.useTrivialCache:
            logger.info(f"trivial Cache hit cnt: {engine.trivialCache.hitcnt}")
            logger.info(f"trivial Cache miss cnt: {engine.trivialCache.misscnt}")
        if engine.useRedundantCache:
            logger.info(f"redundant Cache hit cnt: {engine.redundantCache.hitcnt}")
            logger.info(f"redundant Cache miss cnt: {engine.redundantCache.misscnt}")
        logger.info("")
        engine.logger.info(func_res)
        