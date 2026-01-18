from symbolic_engine import SymbolicEngine, SolveMethod, CheckMode, Architecture
import argparse

parser = argparse.ArgumentParser(description='Asm equivalence checker.')

# engine
parser.add_argument('--arch', '-a', type=str, choices=['x86_64', 'aarch64'], default='aarch64', help='Architecture (default: aarch64)')
parser.add_argument('--loopBound', '-lb', type=int, default=4, help='loop unrolling bound (default: 4)')
parser.add_argument('--callBound', '-cb', type=int, default=4, help='calling stack bound (default: 4)')
parser.add_argument('--file1', '-f1', type=str, required=True, help='The first asm file')
parser.add_argument('--file2', '-f2', type=str, required=True, help='The second asm file')
parser.add_argument('--solver', '-s', type=str, choices=['z3', 'bitwuzla'], default='z3', help='The smt solver (z3/bitwuzla). Default to z3.')
parser.add_argument('--solverTimeout', '-sto', type=int, default=0, help='SMT solver timeout for a single check in milliseconds (default: 0 -- no timeout)')
parser.add_argument('--solveMethod', '-sm', type=str, choices=['empty', 'reg', 'mem', 'all'], default='empty', help='Memory objects to be merged when solving. Default to empty.')
parser.add_argument('--directByte', '-db', action='store_true', help='Prompt that the asm files are in byte form instead of strings. (default off)')
parser.add_argument('--stackArray', '-sa', action='store_true', help='Use independent array to model stack. (default off)')
parser.add_argument('--perByte', '-pb', action='store_true', help='Check equivalence per byte instead of whole array. (default off)')
parser.add_argument('--quiet', '-q', action='store_true', help='Disable verbose logging mode. (default off)')
parser.add_argument('--cexPath', '-cp', type=str, help='The path for counterexample file (json format)')
parser.add_argument('--specPath', '-sp', type=str, help='The path for specification file')
parser.add_argument('--retReg', '-rr', type=str, default='x0', help='The name of return register (default x0, example: -rr x1). Note: `-rr None` to skip register Equivalence Check.')
parser.add_argument('--entryFunc', '-ef', type=str, help='The entry function name for ELF file.')
# simplify
parser.add_argument('--disableSimplify', '-ds', action='store_true', help='Globally disable simplify. (default off).')
# cache
parser.add_argument('--trivialCache', '-tc', action='store_true', help='Enable trivial cache. (default off).')
parser.add_argument('--redundantCache', '-rc', action='store_true', help='Enable redundant cache. (default off).')
parser.add_argument('--unsatCoreCache', '-uc', action='store_true', help='Enable unsat core cache. (default off).')
parser.add_argument('--EquivalentPathCache', '-epc', action='store_true', help='Enable equivalent path projection cache. (default off).')
parser.add_argument('--InequivalentPathCache', '-ipc', action='store_true', help='Enable inequivalent path projection cache. (default off).')
parser.add_argument('--RUCCache', '-ruc', action='store_true', help='Enable unsat core cache for redundant check. (default off).')
parser.add_argument('--RPCache', '-rpc', action='store_true', help='Enable path compatibility cache. (default off).')
parser.add_argument('--modelReuse', '-mr', action='store_true', help='Enable model reuse. (default off).')
parser.add_argument('--modelGeneralize', '-mg', action='store_true', help='Enable model generalization. (default off).')

SOLVE_METHOD_MAP = {'empty': SolveMethod.EMPTY, 'reg': SolveMethod.MERGE_REG, 'mem': SolveMethod.MERGE_MEM, 'all': SolveMethod.MERGE_EVERYTHING}

if __name__ == "__main__":
    args = parser.parse_args()
    arch = Architecture.X86_64 if args.arch == 'x86_64' else Architecture.AARCH64
    engine = SymbolicEngine(
        arch=arch,
        loopBound=args.loopBound,
        callBound=args.callBound,
        solver=args.solver,
        solverTimeout=args.solverTimeout,
        solveMethod=SOLVE_METHOD_MAP[args.solveMethod],
        directByte=args.directByte,
        retReg=args.retReg,
        verbose=not args.quiet,
        entryFunc=args.entryFunc,
        useTrivialCache=args.trivialCache,
        useRedundantCache=args.redundantCache,
        useUnsatCoreCache=args.unsatCoreCache,
        useSimplify=not args.disableSimplify,
        useEPC=args.EquivalentPathCache,
        useIPC=args.InequivalentPathCache,
        useRUC=args.RUCCache,
        useRPC=args.RPCache,
        modelReuse=args.modelReuse,
        modelGeneralize=args.modelGeneralize
    )
    if args.stackArray:
        engine.enableStackArray()
    if args.specPath:
        engine.setPreCondFile(args.specPath)
        engine.setPreCondMode()
    if args.perByte:
        engine.setCheckMode(CheckMode.PERBYTE)
    engine.check2AsmEquivalence(args.file1, args.file2, cexPath=args.cexPath)
