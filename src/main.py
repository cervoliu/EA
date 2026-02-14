from checkAArch64_SE_WIP import symbolic_engine
import argparse

parser = argparse.ArgumentParser(description='Asm equivalence checker.')

parser.add_argument('--loopBound', '-lb', type=int, default=4, help='loop unrolling bound (default: 4)')
parser.add_argument('--callBound', '-cb', type=int, default=4, help='calling stack bound (default: 4)')
parser.add_argument('--file1', '-f1', type=str, required=True, help='The first asm file')
parser.add_argument('--file2', '-f2', type=str, required=True, help='The second asm file')
parser.add_argument('--solver', '-s', type=str, choices=['z3', 'bitwuzla'], default='bitwuzla', help='The smt solver (z3/bitwuzla). Default bitwuzla.')
parser.add_argument('--smtTimeout', '-st', type=int, default=0, help='SMT timeout in milliseconds (default: 0 -- no timeout)')
parser.add_argument('--directByte', '-db', action='store_true', help='Prompt that the asm files are in byte form instead of strings. (default off)')
parser.add_argument('--stackArray', '-sa', action='store_true', help='Use independent array to model stack. (default off)')
parser.add_argument('--perByte', '-pb', action='store_true', help='Check equivalence per byte instead of whole array. (default off)')
parser.add_argument('--quiet', '-q', action='store_true', help='Disable verbose logging mode. (default off)')
parser.add_argument('--cexPath', '-cp', type=str, help='The path for counterexample file (json format)')
parser.add_argument('--specPath', '-sp', type=str, help='The path for specification file')
parser.add_argument('--retReg', '-rr', type=str, default='x0', help='The name of return register (default x0, example: -rr x1). Note: `-rr None` to skip register Equivalence Check.')

if __name__ == "__main__":
    args = parser.parse_args()
    # engine = symbolic_engine(loopBound=args.loopBound,
    #                          callBound=args.callBound,
    #                          sto=args.smtTimeout,
    #                          directByte=args.directByte,
    #                          retReg=args.retReg,
    #                          verbose=not args.quiet,
    #                          solver=args.solver)
    
    engine = symbolic_engine()
    engine.logger.setLevel(logging.DEBUG)
    cex = engine.parseCexFromJson("cex.json")
    engine.seed_ctxt(cex)
    engine.seed_emulate()
    # Force symbolic execution to start from the provided cex as the initial seed
    # so later calls to `symbolicExecution` will use this concrete input.
    engine.generate_init_seed = lambda: [cex]
    # Disable generation of new inputs from path constraints so we only use the injected cex
    engine.disable_new_inputs = True
    
    if args.stackArray:
        engine.enableStackArray()
    if args.specPath:
        engine.setPreCondFile(args.specPath)
        engine.setPreCondMode()
    if args.perByte:
        engine.setCheckMode(engine.CHECKMODE.PERBYTE)
    engine.check2AsmEquivalence(args.file1, args.file2, cexPath=args.cexPath)
