"""
Modular argument parsers for different components.

This module provides separate argument parsers for each component:
- Architecture: Target architecture selection
- Execution: Symbolic execution parameters  
- Equivalence: Equivalence checking parameters
- Cache: Caching optimization parameters
- Logging: Logging configuration parameters

Usage:
    from symbolic_engine.arg_parsers import (
        add_engine_args,
        add_cache_args,
        add_logging_args,
        create_full_parser
    )
    
    # Create a parser with specific components
    parser = argparse.ArgumentParser()
    add_engine_args(parser)
    args = parser.parse_args()
    
    # Or create a full parser with all components
    parser = create_full_parser(description='My tool')
    args = parser.parse_args()
"""

import argparse
from typing import Optional
from .architecture import Architecture

def add_engine_args(parser: argparse.ArgumentParser) -> None:
    """Add engine arguments."""
    group = parser.add_argument_group('Engine')
    group.add_argument(
        '--arch', '-a',
        type=str,
        choices=['x86_64', 'aarch64'],
        default='x86_64',
        help='Target architecture (default: x86_64)'
    )
    group.add_argument(
        '--loopBound', '-lb',
        type=int,
        default=4,
        help='Loop unrolling bound (default: 4)'
    )
    group.add_argument(
        '--callBound', '-cb',
        type=int,
        default=4,
        help='Calling stack bound (default: 4)'
    )
    group.add_argument(
        '--solver', '-s',
        type=str,
        choices=['z3', 'bitwuzla'],
        default='z3',
        help='SMT solver to use (default: z3)'
    )
    group.add_argument(
        '--solverTimeout', '-sto',
        type=int,
        default=0,
        help='SMT solver timeout in milliseconds (default: 0 = no timeout)'
    )
    group.add_argument(
        '--directByte', '-db',
        action='store_true',
        help='Input files are in byte form instead of assembly strings'
    )
    group.add_argument(
        '--stackArray', '-sa',
        action='store_true',
        help='Use independent array to model stack'
    )
    group.add_argument(
        '--entryFunc', '-ef',
        type=str,
        help='Entry function name for ELF files'
    )
    group.add_argument(
        '--specPath', '-sp',
        type=str,
        help='Path to specification file for preconditions'
    )
    group.add_argument(
        '--solveMethod', '-sm',
        type=str,
        choices=['empty', 'reg', 'mem', 'all'],
        default='empty',
        help='Memory objects to merge when solving (default: empty)'
    )
    group.add_argument(
        '--checkMode', '-cm',
        type=str,
        choices=['wholemem', 'perbyte'],
        default='wholemem',
        help='Memory equivalence check mode (default: wholemem)'
    )
    group.add_argument(
        '--retReg', '-rr',
        type=str,
        default='rax',
        help='Return register name (default: rax). Use "None" to skip register check.'
    )
    group.add_argument(
        '--cexPath', '-cp',
        type=str,
        help='Path to save counterexample file (JSON format)'
    )
    group.add_argument(
        '--disableSimplify', '-ds',
        action='store_true',
        help='Disable expression simplification'
    )


def add_cache_args(parser: argparse.ArgumentParser) -> None:
    """Add caching optimization arguments."""
    group = parser.add_argument_group('Cache Optimizations')
    group.add_argument(
        '--trivialCache', '-tc',
        action='store_true',
        help='Enable trivial cache'
    )
    group.add_argument(
        '--redundantCache', '-rc',
        action='store_true',
        help='Enable redundant cache'
    )
    group.add_argument(
        '--unsatCoreCache', '-uc',
        action='store_true',
        help='Enable unsat core cache'
    )
    group.add_argument(
        '--EquivalentPathCache', '-epc',
        action='store_true',
        help='Enable equivalent path projection cache'
    )
    group.add_argument(
        '--InequivalentPathCache', '-ipc',
        action='store_true',
        help='Enable inequivalent path projection cache'
    )
    group.add_argument(
        '--RUCCache', '-ruc',
        action='store_true',
        help='Enable unsat core cache for redundant check'
    )
    group.add_argument(
        '--RPCache', '-rpc',
        action='store_true',
        help='Enable path compatibility cache'
    )
    group.add_argument(
        '--modelReuse', '-mr',
        action='store_true',
        help='Enable model reuse'
    )
    group.add_argument(
        '--modelGeneralize', '-mg',
        action='store_true',
        help='Enable model generalization'
    )


def add_logging_args(parser: argparse.ArgumentParser) -> None:
    """Add logging configuration arguments."""
    group = parser.add_argument_group('Logging')
    group.add_argument(
        '--quiet', '-q',
        action='store_true',
        help='Disable verbose logging'
    )
    group.add_argument(
        '--logLevel', '-ll',
        type=str,
        choices=['DEBUG', 'INFO', 'WARNING', 'ERROR'],
        default='INFO',
        help='Logging level (default: INFO)'
    )
    group.add_argument(
        '--logFile', '-lf',
        type=str,
        help='Path to log file'
    )


def add_tcgen_args(parser: argparse.ArgumentParser) -> None:
    """Add test case generation specific arguments."""
    group = parser.add_argument_group('Test Case Generation')
    group.add_argument(
        '--num', '-n',
        type=int,
        default=1,
        help='Number of test cases per path (default: 1)'
    )


def add_experiment_args(parser: argparse.ArgumentParser) -> None:
    """Add experiment-specific arguments."""
    group = parser.add_argument_group('Experiment')
    group.add_argument(
        '--globalTimeout', '-gt',
        type=int,
        default=60,
        help='Global timeout in seconds (default: 60)'
    )
    group.add_argument(
        '--logSuffix', '-ls',
        type=str,
        default='',
        help='Suffix to append to log directory name'
    )
    group.add_argument(
        '--logName', '-ln',
        type=str,
        help='Name of the log directory'
    )
    group.add_argument(
        '--allPairs', '-ap',
        action='store_true',
        help='Check all pairs instead of just gcc O0 vs others'
    )
    group.add_argument(
        '--save_dir', '-sd',
        type=str,
        default='experiment',
        help='Directory to save log directories (default: experiment)'
    )
    group.add_argument(
        '--data_dir', '-dd',
        type=str,
        default='../newlib-bench/newlib-x64-elf',
        help='Directory of dataset (default: ../newlib-bench/newlib-x64-elf)'
    )


def create_full_parser(description: str = 'Symbolic Execution Engine') -> argparse.ArgumentParser:
    """Create a parser with all component arguments."""
    parser = argparse.ArgumentParser(description=description)
    add_engine_args(parser)
    add_cache_args(parser)
    add_logging_args(parser)
    return parser


def create_equiv_checker_parser(description: str = 'Equivalence Checker') -> argparse.ArgumentParser:
    """Create a parser for equivalence checking tool."""
    parser = argparse.ArgumentParser(description=description)
    add_engine_args(parser)
    add_cache_args(parser)
    add_logging_args(parser)
    
    # Add file arguments specific to equiv checker
    parser.add_argument('--file1', '-f1', type=str, required=True, help='First assembly file')
    parser.add_argument('--file2', '-f2', type=str, required=True, help='Second assembly file')
    
    return parser


def create_tcgen_parser(description: str = 'Test Case Generator') -> argparse.ArgumentParser:
    """Create a parser for test case generation tool."""
    parser = argparse.ArgumentParser(description=description)
    add_engine_args(parser)
    add_tcgen_args(parser)
    add_logging_args(parser)
    
    # Add file arguments specific to tcgen
    parser.add_argument('--file', '-f', type=str, required=True, help='Assembly file for test generation')
    parser.add_argument('--cexPath', '-cp', type=str, required=True, help='Output path for test cases (JSON)')
    parser.add_argument('--retReg', '-rr', type=str, default='x0', help='Return register name (default: x0)')
    
    # Override default solver to bitwuzla for tcgen
    for action in parser._actions:
        if action.dest == 'solver':
            action.default = 'bitwuzla'
            break
    
    return parser


def create_experiment_parser(description: str = 'Experiment Runner') -> argparse.ArgumentParser:
    """Create a parser for experiment tool."""
    parser = argparse.ArgumentParser(description=description)
    add_engine_args(parser)
    add_cache_args(parser)
    add_experiment_args(parser)
    
    return parser


# Helper functions to extract typed configurations from args
def get_architecture(args) -> Architecture:
    """Extract Architecture enum from parsed args."""
    return Architecture.X86_64 if args.arch == 'x86_64' else Architecture.AARCH64

def get_cache_config(args) -> dict:
    """Extract cache configuration from parsed args."""
    return {
        'useTrivialCache': getattr(args, 'trivialCache', False),
        'useRedundantCache': getattr(args, 'redundantCache', False),
        'useUnsatCoreCache': getattr(args, 'unsatCoreCache', False),
        'useEPC': getattr(args, 'EquivalentPathCache', False),
        'useIPC': getattr(args, 'InequivalentPathCache', False),
        'useRUC': getattr(args, 'RUCCache', False),
        'useRPC': getattr(args, 'RPCache', False),
        'modelReuse': getattr(args, 'modelReuse', False),
        'modelGeneralize': getattr(args, 'modelGeneralize', False),
    }

def get_engine_config(args) -> dict:
    """Extract engine configuration from parsed args."""
    from . import SolveMethod, CheckMode
    
    solve_method_map = {
        'empty': SolveMethod.EMPTY,
        'reg': SolveMethod.MERGE_REG,
        'mem': SolveMethod.MERGE_MEM,
        'all': SolveMethod.MERGE_EVERYTHING
    }

    check_mode_map = {
        'wholemem': CheckMode.WHOLEMEM,
        'perbyte': CheckMode.PERBYTE,
    }

    return {
        'loopBound': getattr(args, 'loopBound', 4),
        'callBound': getattr(args, 'callBound', 4),
        'solver': getattr(args, 'solver', 'z3'),
        'solverTimeout': getattr(args, 'solverTimeout', 0),
        'directByte': getattr(args, 'directByte', False),
        'entryFunc': getattr(args, 'entryFunc', None),
        'solveMethod': solve_method_map.get(getattr(args, 'solveMethod', 'empty'), SolveMethod.EMPTY),
        'checkMode': check_mode_map.get(getattr(args, 'checkMode', 'wholemem'), CheckMode.WHOLEMEM),
        'retReg': getattr(args, 'retReg', 'x0'),
        'useSimplify': not getattr(args, 'disableSimplify', False),
    }

def get_logging_config(args) -> dict:
    """Extract logging configuration from parsed args."""
    return {
        'verbose': not getattr(args, 'quiet', False),
        'logLevel': getattr(args, 'logLevel', 'INFO'),
        'logFile': getattr(args, 'logFile', None),
    }
