import sys
sys.path.append('/home/q1w2e3r4/EA/EA/src/symbolic_engine')

from checkAArch64_SE_WIP import symbolic_engine
import argparse

parser = argparse.ArgumentParser(description='Testcase generator.')

parser.add_argument('--bound', '-b', type=int, default=4, help='Equivalence checking bound (default: 4)')
parser.add_argument('--file', '-f', type=str, required=True, help='The asm file to generate testcases')
parser.add_argument('--smtTimeout', '-st', type=int, default=0, help='SMT timeout in milliseconds (default: 0 -- no timeout)')
parser.add_argument('--directByte', '-db', action='store_true', help='Prompt that the asm files are in byte form instead of strings. (default off)')
parser.add_argument('--stackArray', '-sa', action='store_true', help='Use independent array to model stack. (default off)')
parser.add_argument('--cexPath', '-cp', type=str, help='The path for counterexample file (json format)')
parser.add_argument('--retReg', '-rr', type=str, default='x0', help='The name of return register (default x0, example: -rr x1).')
parser.add_argument('--testcase', '-tc', type=str, help='output the testcases covering all paths (if not set, then will not output).')

if __name__ == "__main__":
    args = parser.parse_args()
    engine = symbolic_engine(bound=args.bound, sto=args.smtTimeout, directByte=args.directByte, retReg=args.retReg)
    if args.stackArray:
        engine.enableStackArray()
    engine.symbolicExecution(args.file, testcase_file=args.testcase)

# eg. python src/tc_gen.py -f /home/q1w2e3r4/EA/EA/data/memoryTests/sumArray.s -tc tc.txt