"""
Symbolic Execution Engine for Binary Equivalence Checking.

This package provides a modular symbolic execution framework for
checking the equivalence of binary programs. It supports both
x86_64 and AArch64 architectures.

Main Components:
    - SymbolicEngine: Main entry point for equivalence checking
    - SymbolicExecutor: Handles concolic/symbolic execution
    - EquivalenceChecker: Handles equivalence checking with caching
    - CacheManager: Manages all caching optimizations
    - TimeTracker: Tracks execution time metrics

Architecture Support:
    - Architecture: Enum for supported architectures
    - ArchConfig: Configuration for each architecture

Usage:
    from symbolic_engine import SymbolicEngine, Architecture
    
    # Create engine for x86_64
    engine = SymbolicEngine(arch=Architecture.X86_64)
    
    # Create engine for AArch64
    engine = SymbolicEngine(arch=Architecture.AARCH64)
    
    # Check equivalence
    result, cex = engine.check2AsmEquivalence('prog1.elf', 'prog2.elf')
"""

# Architecture support
from .architecture import (
    Architecture,
    ArchConfig,
    get_arch_config,
    parse_architecture,
)

# Logging
from .logging_config import (
    LoggingManager,
    LoggerNames,
    get_logging_manager,
    get_logger,
    setup_logging,
)

# Time tracking
from .time_tracking import (
    TimeTracker,
    TimeMetrics,
)

# Cache management
from .cache_manager import (
    CacheManager,
    CacheStats,
)

# Components
from .symbolic_executor import SymbolicExecutor
from .equiv_checker import EquivalenceChecker

# Sandbox for counterexample analysis
from .sandbox import (
    Sandbox,
    ExecutionState,
    StateDiff,
    explain_inequivalence,
)

# Main engine
from .engine import (
    SymbolicEngine,
    SolveMethod,
    CheckMode,
    loadAsmFile,
)

# Argument parsers
from .arg_parsers import (
    add_cache_args,
    add_engine_args,
    add_logging_args,
    add_tcgen_args,
    add_experiment_args,
    create_full_parser,
    create_equiv_checker_parser,
    create_tcgen_parser,
    create_experiment_parser,
    get_architecture,
    get_cache_config,
    get_engine_config,
    get_logging_config
)

__all__ = [
    # Architecture
    'Architecture',
    'ArchConfig',
    'get_arch_config',
    'parse_architecture',
    
    # Logging
    'LoggingManager',
    'LoggerNames',
    'get_logging_manager',
    'get_logger',
    'setup_logging',
    
    # Time tracking
    'TimeTracker',
    'TimeMetrics',
    
    # Cache
    'CacheManager',
    'CacheStats',
    
    # Components
    'SymbolicExecutor',
    'EquivalenceChecker',
    
    # Sandbox
    'Sandbox',
    'ExecutionState',
    'StateDiff',
    'explain_inequivalence',
    
    # Main engine
    'SymbolicEngine',
    'SolveMethod',
    'CheckMode',
    'loadAsmFile',
    
    # Argument parsers
    'add_engine_args',
    'add_cache_args',
    'add_logging_args',
    'add_tcgen_args',
    'add_experiment_args',
    'create_full_parser',
    'create_equiv_checker_parser',
    'create_tcgen_parser',
    'create_experiment_parser',
    'get_architecture',
    'get_cache_config',
    'get_engine_config',
    'get_logging_config',
]

__version__ = '2.0.0'
