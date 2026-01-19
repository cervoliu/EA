from symbolic_engine import (
    SymbolicEngine,
    SolveMethod,
    CheckMode,
    Architecture,
    create_equiv_checker_parser,
    get_architecture,
    get_engine_config,
    get_logging_config,
)

parser = create_equiv_checker_parser(description='Asm equivalence checker.')

SOLVE_METHOD_MAP = {'empty': SolveMethod.EMPTY, 'reg': SolveMethod.MERGE_REG, 'mem': SolveMethod.MERGE_MEM, 'all': SolveMethod.MERGE_EVERYTHING}

if __name__ == "__main__":
    args = parser.parse_args()
    
    # Get configurations from modular parsers
    arch = get_architecture(args)
    engine_cfg = get_engine_config(args)
    log_cfg = get_logging_config(args)
    
    engine = SymbolicEngine(
        arch=arch,
        loopBound=engine_cfg['loopBound'],
        callBound=engine_cfg['callBound'],
        solver=engine_cfg['solver'],
        solverTimeout=engine_cfg['solverTimeout'],
        solveMethod=engine_cfg['solveMethod'],
        directByte=engine_cfg['directByte'],
        retReg=engine_cfg['retReg'],
        verbose=log_cfg['verbose'],
        entryFunc=engine_cfg['entryFunc'],
        useSimplify=engine_cfg['useSimplify'],
    )
    if args.stackArray:
        engine.enableStackArray()
    if args.specPath:
        engine.setPreCondFile(args.specPath)
        engine.setPreCondMode()
    if engine_cfg['checkMode'] == CheckMode.PERBYTE:
        engine.setCheckMode(CheckMode.PERBYTE)
    engine.check2AsmEquivalence(args.file1, args.file2, cexPath=args.cexPath)
