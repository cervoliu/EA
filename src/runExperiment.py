from checkAArch64_SE_WIP import symbolic_engine
import os
import logging
import time
import sys
from func_timeout import func_timeout, FunctionTimedOut
from enum import Enum, auto
import argparse

parser = argparse.ArgumentParser(description='Experiment settings.')

parser.add_argument('--loopBound', '-lb', type=int, default=4, help='Equivalence checking loop bound (default: 4)')
parser.add_argument('--callBound', '-cb', type=int, default=4, help='Equivalence checking call bound (default: 4)')
parser.add_argument('--globalTimeout', '-gt', type=int, default=60, help='Global timeout in seconds (default: 60)')
parser.add_argument('--smtTimeout', '-st', type=int, default=0, help='SMT timeout in milliseconds (default: 0 -- no timeout)')
parser.add_argument('--perByte', '-pb', action='store_true', help='Check equivalence per byte instead of whole array. (default off)')
parser.add_argument('--retReg', '-rr', type=str, default='x0', help='The name of return register (default x0, example: -rr x1). Note: `-rr None` to skip register Equivalence Check.')
parser.add_argument('--trivialCache', '-tc', action='store_true', help='Enable trivial cache. (default off).')
parser.add_argument('--redundantCache', '-rc', action='store_true', help='Enable redundant cache. (default off).')
parser.add_argument('--unsatCoreCache', '-uc', action='store_true', help='Enable unsat core cache. (default off).')
parser.add_argument('--disableSimplify', '-ds', action='store_true', help='Globally disable simplify. (default off).')
parser.add_argument('--EquivalentPathCache', '-epc', action='store_true', help='Enable equivalent path cache. (default off).')
parser.add_argument('--InequivalentPathCache', '-ipc', action='store_true', help='Enable inequivalent path cache. (default off).')
parser.add_argument('--logSuffix', '-ls', type=str, default='', help='Suffix to append to the log directory by timestamp.')
parser.add_argument('--logName', '-n', type=str, help='Name of the log directory')
parser.add_argument('--allPairs', '-ap', action='store_true', help='For each function, checking equivalence for all pairs instead of only checking gcc o0 vs others. (default off)')
parser.add_argument('--RUCCache', '-ruc', action='store_true', help='Enable unsat core cache for redundant check. (default off).')
parser.add_argument('--RPCache', '-rpc', action='store_true', help='Enable path compatibility cache. (default off).')
parser.add_argument('--save_dir', '-sd', type=str, default='experiment', help='Directory (under `base_path`) to save the log directories.')
parser.add_argument('--data_dir', '-dd', type=str, default='data/newlib-clean', help='Directory of dataset.')
parser.add_argument('--modelReuse', '-mr', action='store_true', help='Reuse inequivalence model. (default off)')
parser.add_argument('--modelGeneralize', '-mg', action='store_true', help='Enable model generalization. (default off)')

args = parser.parse_args()

base_path = "/home/cervol/EA-paper"
save_path = f"{base_path}/{args.save_dir}"
data_path = f"{base_path}/{args.data_dir}"
# data_path = "/home/cervol/EA/data/newlib-mini/"

include_files = set()
# include_files = set({"wmemchr"})

timestamp = time.strftime("%Y%m%d-%H%M%S")
if args.logName:
    saveDir = f"{save_path}/{args.logName}"
else:
    saveDir = f"{save_path}/{timestamp}-{args.logSuffix}"

if not os.path.exists(saveDir):
    os.makedirs(saveDir)

logger = logging.getLogger(__name__)
engine: symbolic_engine = None

def resetEngine(func_name):
    global engine
    engine = symbolic_engine(logger_name=func_name,
                             useTrivialCache=args.trivialCache,
                             useRedundantCache=args.redundantCache,
                             useUnsatCoreCache=args.unsatCoreCache,
                             useSimplify=not args.disableSimplify,
                             useEPC=args.EquivalentPathCache,
                             useIPC=args.InequivalentPathCache,
                             useRUC=args.RUCCache,
                             useRPC=args.RPCache,
                             modelReuse=args.modelReuse,
                             modelGeneralize=args.modelGeneralize,)
    if not os.path.exists(f"{saveDir}/{func_name}"):
        os.makedirs(f"{saveDir}/{func_name}")
    logFile = f"{saveDir}/{func_name}/engine.log"
    engine.logger.setLevel(logging.INFO)
    engine.logger.addHandler(logging.FileHandler(filename=logFile, mode='w'))
    engine.setSolver("z3")
    if args.smtTimeout > 0:
        engine.setSolverTimeOut(min(args.smtTimeout, args.globalTimeout * 1000))
    else:
        engine.setSolverTimeOut(args.globalTimeout * 1000)
    engine.enableStackArray()
    engine.setCheckMode(engine.CHECKMODE.WHOLEMEM)
    engine.setLoopBound(args.loopBound)
    engine.setCallBound(args.callBound)
    engine.setSolveMethod(engine.SOLVEMETHOD.EMPTY)

def setLogger():
    logger.setLevel(logging.INFO)
    if not os.path.exists(f"{saveDir}"):
        os.makedirs(f"{saveDir}")
    logFile = f"{saveDir}/overall.log"
    logger.addHandler(logging.FileHandler(filename=logFile, mode='w'))
    formatter = logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
    for handler in logger.handlers:
        handler.setFormatter(formatter)

    logger.info("Global timeout: %d seconds", args.globalTimeout)
    logger.info("Data: %s", data_path)
    if args.trivialCache:
        logger.info("Trivial cache: enabled")
    if args.redundantCache:
        logger.info("Redundant cache: enabled")
    if args.unsatCoreCache:
        logger.info("Unsat core cache: enabled")
    if not args.disableSimplify:
        logger.info("Simplify: enabled")
    if args.EquivalentPathCache:
        logger.info("Equivalent path cache: enabled")
    if args.InequivalentPathCache:
        logger.info("Inequivalent path cache: enabled")
    if args.RUCCache:
        logger.info("Unsat core cache for redundant check (RUC): enabled")
    if args.RPCache:
        logger.info("Path compatibility cache (RPC): enabled")
    if args.modelReuse:
        logger.info("Model reuse: enabled")
    logger.info("Equivalence checking loop bound: %d", args.loopBound)
    logger.info("Equivalence checking call bound: %d", args.callBound)

class CheckStatus(Enum):
    EQUIV = auto()
    INEQUIV = auto()
    TIMEOUT = auto()
    ERROR = auto()
class CheckResult:
    def __init__(self, status: CheckStatus,
                 runtime: float = 0.0,
                 solvertime: float = 0.0,
                 solvercalls: int = 0,
                 simptime: float = 0.0,
                 simpcalls: int = 0,
                 message: str = ""):
        self.status = status
        self.runtime = runtime
        self.solvertime = solvertime
        self.solvercalls = solvercalls
        self.simptime = simptime
        self.simpcalls = simpcalls
        self.message = message

    def __str__(self):
        if self.status == CheckStatus.TIMEOUT:
            return f"Result: TIMEOUT: {self.message}"
        elif self.status == CheckStatus.ERROR:
            return f"Result: ERROR: {self.message}"
        else:
            return  f"Result: status={self.status.name}\n" + \
                    f"runtime={self.runtime}\n" + \
                    f"solvertime={self.solvertime}\n" + \
                    f"solvercalls={self.solvercalls}\n" + \
                    f"simptime={self.simptime}\n" + \
                    f"simpcalls={self.simpcalls}\n"
        
class CheckResultAggregator:
    def __init__(self):
        self.counts = {status: 0 for status in CheckStatus}
        self.runtimes = []
        self.solvertimes = []
        self.solvercalls = 0
        self.simptimes = []
        self.simpcalls = 0

    def add(self, result: CheckResult):
        self.counts[result.status] += 1
        # Only collect runtime for equivalence checks that completed successfully.
        if result.status in (CheckStatus.EQUIV, CheckStatus.INEQUIV):
            self.runtimes.append(result.runtime)
            self.solvertimes.append(result.solvertime)
            self.solvercalls += result.solvercalls
            self.simptimes.append(result.simptime)
            self.simpcalls += result.simpcalls

    def stats(self, timelist: list):
        n = len(timelist)
        if n == 0:
            return {
                "total": 0,
                "mean": 0,
                "median": 0,
                "min": 0,
                "max": 0,
            }
        return {
            "total": sum(timelist),
            "mean": sum(timelist) / n,
            "median" : sorted(timelist)[n // 2],
            "min": min(timelist),
            "max": max(timelist),
        }

    def __str__(self):
        countTable = {status.name: count for status, count in self.counts.items()}
        return f"Counts: {countTable}\n" + \
               f"Runtimes: {self.runtimes}\n" + \
               f"Runtime Stats: {self.stats(self.runtimes)}\n" + \
               f"Solver times: {self.solvertimes}\n" + \
               f"Solver time Stats: {self.stats(self.solvertimes)}\n" + \
               f"Total solver calls: {self.solvercalls}\n" + \
               f"Simp times: {self.simptimes}\n" + \
               f"Simp time Stats: {self.stats(self.simptimes)}\n" + \
               f"Total simp calls: {self.simpcalls}\n"

def checkEquivalence(asmFile1: str, asmFile2: str) -> CheckResult:
    """Wrapper to run the equivalence check."""
    try:
        equivalence, _ = func_timeout(args.globalTimeout, engine.check2AsmEquivalence, args=(asmFile1, asmFile2))
        runtime = sum(engine.timeTracker.eqCheck_usr) + sum(engine.timeTracker.eqCheck_sys)
        solvertime = sum(engine.timeTracker.solver_usr) + sum(engine.timeTracker.solver_sys)
        solvercalls = engine.timeTracker.solver_calls
        simptime = sum(engine.timeTracker.simp_usr) + sum(engine.timeTracker.simp_sys)
        simpcalls = engine.timeTracker.simp_calls
        return CheckResult(CheckStatus.EQUIV if equivalence else CheckStatus.INEQUIV,
                           runtime=runtime,
                           solvertime=solvertime,
                           solvercalls=solvercalls,
                           simptime=simptime,
                           simpcalls=simpcalls
                           )
    except (FunctionTimedOut, TimeoutError) as e:
        if isinstance(e, FunctionTimedOut):
            timeoutReason = "engine timeout"
        elif isinstance(e, TimeoutError):
            timeoutReason = "solver timeout"
        return CheckResult(CheckStatus.TIMEOUT, message=timeoutReason)
    except Exception as e:
        return CheckResult(CheckStatus.ERROR, message=str(e))

if __name__ == "__main__":

    # logger
    setLogger()

    # Get all immediate subdirectories (function names)
    func_dirs = set(os.listdir(data_path))

    if include_files:
        func_dirs = include_files
    
    # Skip existing checked functions
    func_dirs.difference_update(os.listdir(saveDir))

    for func_name in func_dirs:
        logger.info(f"Checking function {func_name}")
        resetEngine(func_name)

        files = []
        func_path = os.path.join(data_path, func_name)
        options = os.listdir(func_path)

        def opt_cmp(opt: str):
            if opt.isdigit():
                return int(opt)
            if opt.startswith("gcc_o"):
                return int(opt[-1])
            if opt.startswith("clang_o"):
                return 4 + int(opt[-1])
            raise ValueError(f"Unexpected option: {opt}")

        options = sorted(options, key=opt_cmp)
        for opt in options:
            ver_path = os.path.join(func_path, opt)
            # Try to find either .s (assembly) or .elf (binary) file
            s_file = os.path.join(ver_path, f"{func_name}.s")
            elf_file = os.path.join(ver_path, f"{func_name}.elf")
            if os.path.exists(s_file):
                target_file = s_file
            elif os.path.exists(elf_file):
                target_file = elf_file
            else:
                raise FileNotFoundError(f"Neither {s_file} nor {elf_file} exists.")
            if os.path.exists(target_file):
                files.append(target_file)

        func_res = CheckResultAggregator()

        def check(i, j):
            """Check equivalence between two versions of the same function.
                returns true if the check normaly completes, false if timeout or error.
            """
            ver_i= os.path.basename(os.path.dirname(files[i]))
            ver_j = os.path.basename(os.path.dirname(files[j]))
            pair_res = checkEquivalence(files[i], files[j])
            func_res.add(pair_res)
            engine.logger.info(f"Comparing {ver_i} and {ver_j}")
            engine.logger.info(pair_res)
            if pair_res.status == CheckStatus.TIMEOUT:
                logger.warning(f"Timeout when comparing {ver_i} and {ver_j}: {pair_res.message}")
            elif pair_res.status == CheckStatus.ERROR:
                logger.error(f"Error when comparing {ver_i} and {ver_j}: {pair_res.message}")
            elif pair_res.status == CheckStatus.INEQUIV:
                logger.warning(f"Non-equivalence detected between {ver_i} and {ver_j}")
            return pair_res.status != CheckStatus.TIMEOUT and pair_res.status != CheckStatus.ERROR

        if args.allPairs:
            for i in range(0, len(files)):
                for j in range(i + 1, len(files)):
                    check(i, j)
        else:
            for i in range(1, len(files)):
                if not check(0, i): # timeout or error
                    break
        
        engine.symbolicExecution.cache_clear()
        engine.simp.cache_clear()
        engine.logger.info(func_res)
        logger.info(func_res)
        if engine.useTrivialCache:
            logger.info(f"trivial Cache hit cnt: {engine.trivialCache.hitcnt}")
            logger.info(f"trivial Cache miss cnt: {engine.trivialCache.misscnt}")
        if engine.useRedundantCache:
            logger.info(f"redundant Cache hit cnt: {engine.redundantCache.hitcnt}")
            logger.info(f"redundant Cache miss cnt: {engine.redundantCache.misscnt}")
        if engine.useUnsatCoreCache:
            logger.info(f"unsatCore Cache hit cnt: {engine.unsatCoreCache.hitcnt}")
            logger.info(f"unsatCore Cache miss cnt: {engine.unsatCoreCache.misscnt}")
        if engine.useEPC:
            logger.info(f"eq pathReg Cache hit cnt: {engine.eqPathRegCache.hitcnt}")
            logger.info(f"eq pathReg Cache miss cnt: {engine.eqPathRegCache.misscnt}")
            logger.info(f"eq pathMem Cache hit cnt: {engine.eqPathMemCache.hitcnt}")
            logger.info(f"eq pathMem Cache miss cnt: {engine.eqPathMemCache.misscnt}")
        if engine.useIPC:
            logger.info(f"ineq pathReg Cache hit cnt: {engine.ineqPathRegCache.hitcnt}")
            logger.info(f"ineq pathReg Cache miss cnt: {engine.ineqPathRegCache.misscnt}")
            logger.info(f"ineq pathMem Cache hit cnt: {engine.ineqPathMemCache.hitcnt}")
            logger.info(f"ineq pathMem Cache miss cnt: {engine.ineqPathMemCache.misscnt}")
        if engine.useRUC:
            logger.info(f"RUC Cache hit cnt: {engine.ruc.hitcnt}")
            logger.info(f"RUC Cache miss cnt: {engine.ruc.misscnt}")
        if engine.useRPC:
            logger.info(f"RPC Cache hit cnt: {engine.rpc.hitcnt}")
            logger.info(f"RPC Cache miss cnt: {engine.rpc.misscnt}")
        if engine.modelReuse:
            logger.info(f"reg Model Cache hit cnt: {engine.regModelCache.hitcnt}")
            logger.info(f"reg Model Cache miss cnt: {engine.regModelCache.misscnt}")
            logger.info(f"mem Model Cache hit cnt: {engine.memModelCache.hitcnt}")
            logger.info(f"mem Model Cache miss cnt: {engine.memModelCache.misscnt}")
        logger.info("")