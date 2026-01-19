from symbolic_engine import (
    SymbolicEngine,
    SolveMethod,
    Architecture,
    create_tcgen_parser,
    get_architecture,
    get_engine_config,
    get_logging_config,
)

parser = create_tcgen_parser(description='Asm test case generator.')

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
        casePerPath=args.num,
        solverTimeout=engine_cfg['solverTimeout'],
        directByte=engine_cfg['directByte'],
        retReg=args.retReg if hasattr(args, 'retReg') else 'x0',
        verbose=log_cfg['verbose'],
        solver=engine_cfg['solver']
    )
    if args.stackArray:
        engine.enableStackArray()
    if args.specPath:
        engine.setPreCondFile(args.specPath)
        engine.setPreCondMode()
    engine.symbolicExecution(args.file, tc_path=args.cexPath)
