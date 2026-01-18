from symbolic_engine import SymbolicEngine, SolveMethod, Architecture
import argparse

parser = argparse.ArgumentParser(description='Asm test case generator.')

parser.add_argument('--arch', '-a', type=str, choices=['x86_64', 'aarch64'], default='aarch64', help='Architecture (default: aarch64)')
parser.add_argument('--loopBound', '-lb', type=int, default=4, help='loop unrolling bound (default: 4)')
parser.add_argument('--callBound', '-cb', type=int, default=4, help='calling stack bound (default: 4)')
parser.add_argument('--file', '-f', type=str, required=True, help='The asm file for test case generation.')
parser.add_argument('--solver', '-s', type=str, choices=['z3', 'bitwuzla'], default='bitwuzla', help='The smt solver (z3/bitwuzla). Default bitwuzla.')
parser.add_argument('--smtTimeout', '-st', type=int, default=0, help='SMT timeout in milliseconds (default: 0 -- no timeout)')
parser.add_argument('--num', '-n', type=int, default=1, help='Test cases per path (default: 1)')
parser.add_argument('--directByte', '-db', action='store_true', help='Prompt that the asm files are in byte form instead of strings. (default off)')
parser.add_argument('--stackArray', '-sa', action='store_true', help='Use independent array to model stack. (default off)')
parser.add_argument('--cexPath', '-cp', type=str, required=True, help='The path for counterexample file (json format)')
parser.add_argument('--specPath', '-sp', type=str, help='The path for specification file')
parser.add_argument('--retReg', '-rr', type=str, default='x0', help='The name of return register (default x0, example: -rr x1).')
parser.add_argument('--quiet', '-q', action='store_true', help='Disable verbose logging mode. (default off)')

if __name__ == "__main__":
    args = parser.parse_args()
    arch = Architecture.X86_64 if args.arch == 'x86_64' else Architecture.AARCH64
    engine = SymbolicEngine(
        arch=arch,
        bound=args.loopBound,
        callBound=args.callBound,
        casePerPath=args.num,
        sto=args.smtTimeout,
        directByte=args.directByte,
        retReg=args.retReg,
        verbose=not args.quiet,
        solver=args.solver
    )
    if args.stackArray:
        engine.enableStackArray()
    if args.specPath:
        engine.setPreCondFile(args.specPath)
        engine.setPreCondMode()
    engine.symbolicExecution(args.file, tc_path=args.cexPath)
