"""
Unified Symbolic Execution Engine for Binary Equivalence Checking.

This module provides the main entry point for the symbolic execution
and equivalence checking framework. It supports multiple architectures
(x86_64 and AArch64) and provides a clean API for:
- Symbolic execution of binary programs
- Equivalence checking between two programs
- Test case generation
- Counterexample generation

The engine is composed of modular components:
- SymbolicExecutor: Handles concolic execution
- EquivalenceChecker: Handles equivalence checking with caching
- CacheManager: Manages all caching optimizations
- TimeTracker: Tracks execution time metrics
"""

from __future__ import annotations
from typing import Set, Tuple, Dict, List, Optional, Any
from enum import Enum, auto
from functools import cache
import logging
import os
import sys
import json
import resource

from triton import (
    TritonContext, ARCH, Instruction, MemoryAccess,
    CPUSIZE, CALLBACK, MODE, SOLVER, SOLVER_STATE,
    AST_NODE, SYMBOLIC, AST_REPRESENTATION, OPCODE,
)

# Import components
from .architecture import Architecture, get_arch_config, ArchConfig, parse_architecture
from .logging_config import get_logging_manager, setup_logging, LoggerNames
from .time_tracking import TimeTracker
from .cache_manager import CacheManager
from .symbolic_executor import SymbolicExecutor
from .equiv_checker import EquivalenceChecker

# Import dependencies
try:
    from transformer import parse_formula_file
    from asm2byte import asmFile2Byte, asmStr2Byte, DEF_TEXT_ADDR
    from basicConfig import *
except ImportError:
    _base_dir = os.path.dirname(os.path.abspath(__file__))
    sys.path.insert(0, os.path.join(_base_dir, '..', 'preProcess'))
    sys.path.insert(0, os.path.join(_base_dir, '..', 'specification'))
    from transformer import parse_formula_file
    from asm2byte import asmFile2Byte, asmStr2Byte, DEF_TEXT_ADDR
    from basicConfig import *

try:
    import lief
except ImportError:
    lief = None


class SolveMethod(Enum):
    """Constraint merging methods for equivalence checking."""
    EMPTY = auto()
    MERGE_REG = auto()
    MERGE_MEM = auto()
    MERGE_EVERYTHING = auto()


class CheckMode(Enum):
    """Memory checking modes."""
    WHOLEMEM = auto()  # Check whole memory as array
    PERBYTE = auto()   # Check memory per byte


class SymbolicEngine:
    """
    Unified symbolic execution engine for equivalence checking.
    
    This class provides a high-level API for symbolic execution and
    equivalence checking of binary programs. It supports both x86_64
    and AArch64 architectures.
    
    Example usage:
        # Create engine for x86_64
        engine = SymbolicEngine(arch=Architecture.X86_64)
        
        # Or create with string
        engine = SymbolicEngine(arch='x86_64')
        
        # Configure options
        engine.enable_stack_array()
        engine.set_loop_bound(10)
        
        # Check equivalence
        result, cex = engine.check_equivalence('prog1.elf', 'prog2.elf')
        
        if result:
            print("Programs are equivalent")
        else:
            print("Programs are NOT equivalent")
            print(f"Counterexample: {cex}")
    """
    
    # Expose enums for backward compatibility
    SOLVEMETHOD = SolveMethod
    CHECKMODE = CheckMode
    TimeTracker = TimeTracker
    
    # Constants
    memPrefix = "mem"
    addrPrefix = "addr"
    
    def __init__(
        self,
        arch: Architecture | str = Architecture.X86_64,
        logger_name: str = "SymbolicEngine",
        # Execution options
        loop_bound: int = 4,
        call_bound: int = 4,
        sto: int = 0,  # solver timeout
        stack_array: bool = False,
        check_mode: CheckMode = CheckMode.WHOLEMEM,
        direct_byte: bool = False,
        entry_func: Optional[str] = None,
        text: int = DEF_TEXT_ADDR,
        ret_reg: Optional[str] = None,
        solver: str = 'z3',
        solve_method: str = 'empty',
        # Cache options
        use_trivial_cache: bool = False,
        use_redundant_cache: bool = False,
        use_unsat_core_cache: bool = False,
        use_rpc: bool = False,
        use_ruc: bool = False,
        model_reuse: bool = False,
        model_generalize: bool = False,
        use_simplify: bool = True,
        use_epc: bool = False,
        use_ipc: bool = False,
        # Other options
        case_per_path: int = 1,
        verbose: bool = False,
        # Legacy kwargs support
        **kwargs,
    ):
        """
        Initialize the symbolic engine.
        
        Args:
            arch: Target architecture (Architecture enum or string)
            logger_name: Logger identifier
            loop_bound: Maximum loop iterations
            call_bound: Maximum call depth
            sto: Solver timeout in milliseconds (0 = no timeout)
            stack_array: Use independent array for stack
            check_mode: Memory checking mode
            direct_byte: Direct byte loading mode
            entry_func: Entry function name for ELF files
            text: Base address for .text section
            ret_reg: Return register name (default: architecture-specific)
            solver: SMT solver ('z3' or 'bitwuzla')
            solve_method: Constraint merging method
            use_trivial_cache: Enable trivial result caching
            use_redundant_cache: Enable redundant constraint caching
            use_unsat_core_cache: Enable unsat core caching
            use_rpc: Enable redundant path caching
            use_ruc: Enable redundant unsat core caching
            model_reuse: Enable model reuse optimization
            model_generalize: Enable model generalization
            use_simplify: Enable AST simplification
            use_epc: Enable equivalent path caching
            use_ipc: Enable inequivalent path caching
            case_per_path: Test cases per path
            verbose: Verbose output
        """
        # Handle legacy kwargs
        loop_bound = kwargs.get('loopBound', loop_bound)
        call_bound = kwargs.get('callBound', call_bound)
        sto = kwargs.get('solverTimeout', sto)
        stack_array = kwargs.get('stackArray', stack_array)
        check_mode = kwargs.get('checkMode', check_mode)
        direct_byte = kwargs.get('directByte', direct_byte)
        entry_func = kwargs.get('entryFunc', entry_func)
        text = kwargs.get('textAddr', text)
        ret_reg = kwargs.get('retReg', ret_reg)
        use_trivial_cache = kwargs.get('useTrivialCache', use_trivial_cache)
        use_redundant_cache = kwargs.get('useRedundantCache', use_redundant_cache)
        use_unsat_core_cache = kwargs.get('useUnsatCoreCache', use_unsat_core_cache)
        use_rpc = kwargs.get('useRPC', use_rpc)
        use_ruc = kwargs.get('useRUC', use_ruc)
        model_reuse = kwargs.get('modelReuse', model_reuse)
        model_generalize = kwargs.get('modelGeneralize', model_generalize)
        use_simplify = kwargs.get('useSimplify', use_simplify)
        use_epc = kwargs.get('useEPC', use_epc)
        use_ipc = kwargs.get('useIPC', use_ipc)
        case_per_path = kwargs.get('casePerPath', case_per_path)
        solve_method = kwargs.get('solveMethod', solve_method)
        
        # Parse architecture
        if isinstance(arch, str):
            self.arch = parse_architecture(arch)
        else:
            self.arch = arch
        
        self.arch_config = get_arch_config(self.arch)
        
        # Store configuration
        self.identifier = logger_name
        self.loop_bound = loop_bound
        self.call_bound = call_bound
        self.solver_timeout = sto
        self.stack_array = stack_array
        self.check_mode = check_mode
        self.direct_byte = direct_byte
        self.entry_func = entry_func
        self.text_addr = text
        self.entry_addr = text
        self.case_per_path = case_per_path
        self.verbose = verbose
        self.use_simplify = use_simplify
        
        # Initialize logging
        self.logger = logging.getLogger(f"EA.{logger_name}")
        
        # Initialize Triton context
        self.ctx = TritonContext(self.arch_config.triton_arch)
        
        # Set return register
        self.ret_reg_name = ret_reg or self.arch_config.default_ret_reg
        self.setReturnRegisterName(self.ret_reg_name)
        
        # Set solver
        self.setSolver(solver)
        
        # Set solve method
        self.setSolveMethod(solve_method)
        
        # Initialize components
        self.time_tracker = TimeTracker(logger=self.logger)
        
        self.cache_manager = CacheManager(
            logger=self.logger,
            use_trivial_cache=use_trivial_cache,
            use_redundant_cache=use_redundant_cache,
            use_unsat_core_cache=use_unsat_core_cache,
            use_epc=use_epc,
            use_ipc=use_ipc,
            use_rpc=use_rpc,
            use_ruc=use_ruc,
            use_model_reuse=model_reuse,
            use_model_generalize=model_generalize,
        )
        
        # Memory and register records
        self.read_mem: Set[MemoryAccess] = set()
        self.write_mem: Set[MemoryAccess] = set()
        self.read_reg: Set = set()  # Set of Register objects
        
        # Preconditions - NOTE: We only store the file path, not parsed AST nodes.
        # AST nodes are context-specific and become invalid after ctx.reset().
        # Use get_preconditions() to get fresh preconditions for the current context.
        self._preCondFile: str = ""
        
        # Rodata constraints storage: list of (address, byte_value) tuples
        # These are recreated as AST nodes when get_preconditions() is called
        self._rodata_constraints: List[Tuple[int, int]] = []
        
        # Caches
        self.byte_cache: Dict[str, Tuple[bytes, int]] = {}
        
        # Return bytes
        self._ret_bytes = bytes.fromhex(asmStr2Byte("ret", method=DEF_ASM_METHOD)[0])
        
        # First run flag
        self._first_run = True
        
        # For backward compatibility
        self._setup_backward_compat_caches()
    
    def _setup_backward_compat_caches(self):
        """Setup backward compatibility with old cache interface."""
        # These are accessed directly by old code
        self.trivialCache = self.cache_manager.trivial_cache
        self.redundantCache = self.cache_manager.redundant_cache
        self.unsatCoreCache = self.cache_manager.unsat_core_cache
        self.eqPathRegCache = self.cache_manager.eq_path_reg_cache
        self.eqPathMemCache = self.cache_manager.eq_path_mem_cache
        self.ineqPathRegCache = self.cache_manager.ineq_path_reg_cache
        self.ineqPathMemCache = self.cache_manager.ineq_path_mem_cache
        self.regModelCache = self.cache_manager.reg_model_cache
        self.memModelCache = self.cache_manager.mem_model_cache
        self.rpc = self.cache_manager.rpc
        self.ruc = self.cache_manager.ruc
    
    # =========================================================================
    # Configuration Properties (for backward compatibility)
    # =========================================================================
    
    @property
    def loopBound(self) -> int:
        return self.loop_bound
    
    @loopBound.setter
    def loopBound(self, value: int):
        self.loop_bound = value
    
    @property
    def callBound(self) -> int:
        return self.call_bound
    
    @callBound.setter
    def callBound(self, value: int):
        self.call_bound = value
    
    @property
    def solverTimeout(self) -> int:
        return self.solver_timeout
    
    @solverTimeout.setter
    def solverTimeout(self, value: int):
        self.solver_timeout = value
    
    @property
    def stackArray(self) -> bool:
        return self.stack_array
    
    @stackArray.setter
    def stackArray(self, value: bool):
        self.stack_array = value
    
    @property
    def checkMode(self) -> CheckMode:
        return self.check_mode
    
    @checkMode.setter
    def checkMode(self, value: CheckMode):
        self.check_mode = value
    
    @property
    def directByte(self) -> bool:
        return self.direct_byte
    
    @directByte.setter
    def directByte(self, value: bool):
        self.direct_byte = value
    
    @property
    def entryFunc(self) -> Optional[str]:
        return self.entry_func
    
    @entryFunc.setter
    def entryFunc(self, value: str):
        self.entry_func = value
    
    @property
    def textAddr(self) -> int:
        return self.text_addr
    
    @textAddr.setter
    def textAddr(self, value: int):
        self.text_addr = value
    
    @property
    def entryAddr(self) -> int:
        return self.entry_addr
    
    @entryAddr.setter
    def entryAddr(self, value: int):
        self.entry_addr = value
    
    @property
    def retRegName(self) -> Optional[str]:
        return self.ret_reg_name
    
    @retRegName.setter
    def retRegName(self, value: str):
        self.ret_reg_name = value
    
    @property
    def casePerPath(self) -> int:
        return self.case_per_path
    
    @casePerPath.setter
    def casePerPath(self, value: int):
        self.case_per_path = value
    
    @property
    def useSimplify(self) -> bool:
        return self.use_simplify
    
    @useSimplify.setter
    def useSimplify(self, value: bool):
        self.use_simplify = value
    
    @property
    def useTrivialCache(self) -> bool:
        return self.cache_manager.use_trivial_cache
    
    @useTrivialCache.setter
    def useTrivialCache(self, value: bool):
        self.cache_manager.use_trivial_cache = value
    
    @property
    def useRedundantCache(self) -> bool:
        return self.cache_manager.use_redundant_cache
    
    @useRedundantCache.setter
    def useRedundantCache(self, value: bool):
        self.cache_manager.use_redundant_cache = value
    
    @property
    def useUnsatCoreCache(self) -> bool:
        return self.cache_manager.use_unsat_core_cache
    
    @useUnsatCoreCache.setter
    def useUnsatCoreCache(self, value: bool):
        self.cache_manager.use_unsat_core_cache = value
    
    @property
    def useEPC(self) -> bool:
        return self.cache_manager.use_epc
    
    @useEPC.setter
    def useEPC(self, value: bool):
        self.cache_manager.use_epc = value
    
    @property
    def useIPC(self) -> bool:
        return self.cache_manager.use_ipc
    
    @useIPC.setter
    def useIPC(self, value: bool):
        self.cache_manager.use_ipc = value
    
    @property
    def useRPC(self) -> bool:
        return self.cache_manager.use_rpc
    
    @useRPC.setter
    def useRPC(self, value: bool):
        self.cache_manager.use_rpc = value
    
    @property
    def useRUC(self) -> bool:
        return self.cache_manager.use_ruc
    
    @useRUC.setter
    def useRUC(self, value: bool):
        self.cache_manager.use_ruc = value
    
    @property
    def modelReuse(self) -> bool:
        return self.cache_manager.use_model_reuse
    
    @modelReuse.setter
    def modelReuse(self, value: bool):
        self.cache_manager.use_model_reuse = value
    
    @property
    def modelGeneralize(self) -> bool:
        return self.cache_manager.use_model_generalize
    
    @modelGeneralize.setter
    def modelGeneralize(self, value: bool):
        self.cache_manager.use_model_generalize = value
    
    @property
    def firstRun(self) -> bool:
        return self._first_run
    
    @firstRun.setter
    def firstRun(self, value: bool):
        self._first_run = value
    
    @property
    def timeTracker(self) -> TimeTracker:
        return self.time_tracker
    
    @property
    def byteCache(self) -> Dict:
        return self.byte_cache
    
    @byteCache.setter
    def byteCache(self, value: Dict):
        self.byte_cache = value
    
    # =========================================================================
    # Configuration Methods
    # =========================================================================
    
    def setPreCondFile(self, path: str) -> None:
        """Set the precondition file path."""
        self.logger.info(f"Set precondition file path to {path}.")
        self.preCondFile = path
    
    def clearPreCondFile(self) -> None:
        """Clear the precondition file."""
        self.setPreCondFile("")
    
    def setCasePerPath(self, num: int) -> None:
        """Set test cases per path."""
        self.logger.info(f"Set case per path to {num}.")
        self.case_per_path = num
    
    def setReturnRegisterName(self, regName: str) -> None:
        """Set the return register for equivalence checking."""
        reg = self.getRegisterByName(regName)
        if reg:
            self.logger.info(f"Set return register to {regName}.")
            self.ret_reg_name = regName
        else:
            self.logger.error(f"Invalid register name: {regName}. Setting to None.")
            self.ret_reg_name = None
    
    def setEntryFunc(self, entryFunc: str) -> None:
        """Set the entry function name for ELF inputs."""
        self.entry_func = entryFunc
        self.logger.info(f"Set entry function to {entryFunc}.")
    
    def setCheckMode(self, checkMode: CheckMode) -> None:
        """Set the memory checking mode."""
        assert isinstance(checkMode, CheckMode), f"{checkMode} is not a CheckMode"
        self.check_mode = checkMode
        self.logger.info(f"Set check mode to {checkMode}.")
    
    def getRegisterByName(self, regName: str) -> Optional[Any]:
        """Get a register object by name."""
        for reg in self.ctx.getAllRegisters():
            if reg.getName() == regName:
                return reg
        return None
    
    def setLoopBound(self, loopBound: int) -> None:
        """Set maximum loop iterations."""
        self.logger.info(f"Set loop bound to {loopBound}.")
        self.loop_bound = loopBound
    
    def setCallBound(self, callBound: int) -> None:
        """Set maximum call depth."""
        self.logger.info(f"Set call bound to {callBound}.")
        self.call_bound = callBound
    
    def setSolverTimeOut(self, timeout: int) -> None:
        """Set solver timeout in milliseconds."""
        self.solver_timeout = timeout
    
    def getSolverTimeOut(self) -> int:
        """Get solver timeout."""
        return self.solver_timeout
    
    def setSolveMethod(self, method) -> None:
        """Set the constraint merging method."""
        if isinstance(method, SolveMethod):
            self.solve_method = method
            self.logger.info(f"Set solve method to {method}.")
        elif isinstance(method, str):
            method_map = {
                'empty': SolveMethod.EMPTY,
                'reg': SolveMethod.MERGE_REG,
                'mem': SolveMethod.MERGE_MEM,
                'all': SolveMethod.MERGE_EVERYTHING,
            }
            self.solve_method = method_map.get(method, SolveMethod.EMPTY)
            if method not in method_map:
                self.logger.error(f"Invalid solve method: {method}. Defaulting to empty.")
            self.logger.info(f"Set solve method to {self.solve_method}.")
    
    def getSolveMethod(self) -> SolveMethod:
        """Get current solve method."""
        return self.solve_method
    
    def setSolver(self, solver: str) -> None:
        """Set the SMT solver."""
        if solver == 'z3':
            self.logger.info("Set SMT solver to Z3.")
            self.solver = SOLVER.Z3
        elif solver == 'bitwuzla':
            self.logger.info("Set SMT solver to BITWUZLA.")
            self.solver = SOLVER.BITWUZLA
        else:
            self.logger.error(f"Invalid solver: {solver}. Defaulting to Z3.")
            self.solver = SOLVER.Z3
        self.ctx.setSolver(self.solver)
    
    def getSolver(self):
        """Get current solver."""
        return self.ctx.getSolver()
    
    # =========================================================================
    # Enable/Disable Methods
    # =========================================================================
    
    def enableStackArray(self) -> None:
        """Enable stack array mode."""
        self.logger.info("Enable stack array mode.")
        self.stack_array = True
    
    def disableStackArray(self) -> None:
        """Disable stack array mode."""
        self.logger.info("Disable stack array mode.")
        self.stack_array = False
    
    def enableTrivialCache(self) -> None:
        """Enable trivial cache."""
        self.cache_manager.enable_trivial_cache()
    
    def disableTrivialCache(self) -> None:
        """Disable trivial cache."""
        self.cache_manager.disable_trivial_cache()
    
    def enableRedundantCache(self) -> None:
        """Enable redundant cache."""
        self.cache_manager.enable_redundant_cache()
    
    def disableRedundantCache(self) -> None:
        """Disable redundant cache."""
        self.cache_manager.disable_redundant_cache()
    
    def enableUnsatCoreCache(self) -> None:
        """Enable unsat core cache."""
        self.cache_manager.enable_unsat_core_cache()
    
    def disableUnsatCoreCache(self) -> None:
        """Disable unsat core cache."""
        self.cache_manager.disable_unsat_core_cache()
    
    def enableSimplify(self) -> None:
        """Enable AST simplification."""
        self.logger.info("Enable simplify.")
        self.use_simplify = True
    
    def disableSimplify(self) -> None:
        """Disable AST simplification."""
        self.logger.info("Disable simplify.")
        self.use_simplify = False
    
    def enableEPC(self) -> None:
        """Enable equivalent path cache."""
        self.cache_manager.enable_epc()
    
    def disableEPC(self) -> None:
        """Disable equivalent path cache."""
        self.cache_manager.disable_epc()
    
    def enableIPC(self) -> None:
        """Enable inequivalent path cache."""
        self.cache_manager.enable_ipc()
    
    def disableIPC(self) -> None:
        """Disable inequivalent path cache."""
        self.cache_manager.disable_ipc()
    
    def enableRPC(self) -> None:
        """Enable redundant path cache."""
        self.cache_manager.enable_rpc()
    
    def disableRPC(self) -> None:
        """Disable redundant path cache."""
        self.cache_manager.disable_rpc()
    
    def enableRUC(self) -> None:
        """Enable redundant unsat core cache."""
        self.cache_manager.enable_ruc()
    
    def disableRUC(self) -> None:
        """Disable redundant unsat core cache."""
        self.cache_manager.disable_ruc()
    
    def enableModelReuse(self) -> None:
        """Enable model reuse."""
        self.cache_manager.enable_model_reuse()
    
    def disableModelReuse(self) -> None:
        """Disable model reuse."""
        self.cache_manager.disable_model_reuse()
    
    def enableModelGeneralize(self) -> None:
        """Enable model generalization."""
        self.cache_manager.enable_model_generalize()
    
    def disableModelGeneralize(self) -> None:
        """Disable model generalization."""
        self.cache_manager.disable_model_generalize()
    
    # =========================================================================
    # Memory/Register Record Management
    # =========================================================================
    
    def readMemCallback(self, ctx: TritonContext, memAccess: MemoryAccess):
        """Callback to collect memory reads."""
        self.read_mem.add(memAccess)
    
    def writeMemCallback(self, ctx: TritonContext, memAccess: MemoryAccess, value):
        """Callback to collect memory writes."""
        sp_name = self.arch_config.stack_pointer_name
        if not self.stack_array or \
            (not memAccess.getBaseRegister() or 
             memAccess.getBaseRegister().getName() != sp_name):
            self.logger.debug(f"Collect written memory {memAccess}")
            self.write_mem.add(memAccess)
    
    def readRegCallback(self, ctx: TritonContext, reg):
        """Callback to collect register reads."""
        self.logger.debug(f"Collect read reg {reg}")
        self.read_reg.add(ctx.getParentRegister(reg))
    
    def clearReadMemRecord(self) -> None:
        """Clear read memory records."""
        self.read_mem.clear()
    
    def clearWrittenMemRecord(self) -> None:
        """Clear written memory records."""
        self.write_mem.clear()
    
    def clearAllMemRecord(self) -> None:
        """Clear all memory records."""
        self.clearReadMemRecord()
        self.clearWrittenMemRecord()
    
    def clearReadRegRecord(self) -> None:
        """Clear read register records."""
        self.read_reg.clear()
    
    def clearAllRegRecord(self) -> None:
        """Clear all register records."""
        self.clearReadRegRecord()
    
    def clearAllRecord(self) -> None:
        """Clear all records."""
        self.clearAllMemRecord()
        self.clearAllRegRecord()
    
    # =========================================================================
    # Precondition Management
    # =========================================================================
    
    @property
    def preCondFile(self) -> str:
        """Get the precondition file path."""
        return self._preCondFile
    
    @preCondFile.setter
    def preCondFile(self, value: str) -> None:
        """Set the precondition file path."""
        self._preCondFile = value
    
    @property
    def preCond(self) -> List:
        """
        Get preconditions for the current context.
        
        NOTE: This property returns freshly parsed preconditions every time,
        ensuring they are valid for the current Triton context.
        Do NOT cache the returned list - AST nodes become invalid after ctx.reset().
        """
        return self.get_preconditions()
    
    def get_preconditions(self) -> List:
        """
        Get fresh preconditions for the current context.
        
        This method parses the precondition file and recreates rodata constraints
        each time it's called, ensuring the AST nodes are valid for the current context.
        
        Returns:
            List of AST constraint nodes
        """
        result = []
        
        # Parse file preconditions
        if self._preCondFile:
            result.extend(parse_formula_file(self._preCondFile, self.ctx))
        
        # Recreate rodata constraints
        if self._rodata_constraints:
            ast = self.ctx.getAstContext()
            for addr, byte_val in self._rodata_constraints:
                mem_ast = self.ctx.getMemoryAst(MemoryAccess(addr, CPUSIZE.BYTE))
                result.append(ast.equal(mem_ast, ast.bv(byte_val, 8)))
        
        return result
    
    def add_rodata_constraint(self, addr: int, byte_val: int) -> None:
        """Add a rodata constraint (address, value pair)."""
        self._rodata_constraints.append((addr, byte_val))
    
    def clear_rodata_constraints(self) -> None:
        """Clear all rodata constraints."""
        self._rodata_constraints.clear()
    
    def _extract_rodata_constraints(self, path: str) -> None:
        """
        Extract memory constraints from an ELF file without loading into context.
        
        This populates _rodata_constraints so that equivalence checking
        will use the correct memory constraints for:
        - .rodata: Read-only data (constants, string literals)
        - .data: Initialized global/static variables
        - .bss: Uninitialized global/static variables (zero-initialized)
        
        Args:
            path: Path to ELF file
        """
        if not path.endswith('.s') and lief:
            try:
                binary = lief.parse(path)
                if binary:
                    for sec in binary.sections:
                        # Handle .rodata sections (read-only constants)
                        if sec.name and sec.name.startswith('.rodata') and sec.size > 0:
                            vma = sec.virtual_address
                            content = bytes(sec.content)
                            for i, byte_val in enumerate(content):
                                self.add_rodata_constraint(vma + i, byte_val)
                        
                        # Handle .data sections (initialized global/static variables)
                        elif sec.name and sec.name == '.data' and sec.size > 0:
                            vma = sec.virtual_address
                            content = bytes(sec.content)
                            for i, byte_val in enumerate(content):
                                self.add_rodata_constraint(vma + i, byte_val)
                        
                        # Handle .bss sections (zero-initialized global/static variables)
                        elif sec.name and sec.name == '.bss' and sec.size > 0:
                            vma = sec.virtual_address
                            for i in range(sec.size):
                                self.add_rodata_constraint(vma + i, 0)
            except Exception as e:
                self.logger.warning(f"Failed to extract memory constraints from {path}: {e}")
    
    def addPreCond(self, preCond) -> None:
        """
        Add a precondition constraint.
        
        DEPRECATED: This method is kept for backward compatibility but should not be used.
        AST nodes become invalid after ctx.reset(). Use set precondition file instead.
        """
        import warnings
        warnings.warn(
            "addPreCond() is deprecated and unsafe. AST nodes become invalid after ctx.reset(). "
            "Use setPreCondFile() instead.",
            DeprecationWarning,
            stacklevel=2
        )
    
    def setPreCondByFile(self) -> None:
        """
        Load preconditions from file.
        
        DEPRECATED: Preconditions are now loaded on-demand via get_preconditions().
        This method is a no-op for backward compatibility.
        """
        pass  # No-op - preconditions are loaded on-demand
    
    def setPreCondMode(self) -> None:
        """Set context mode for preconditions."""
        self.ctx.setMode(MODE.MEMORY_ARRAY, True)
        if self.stack_array:
            self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)
    
    # =========================================================================
    # Context Management
    # =========================================================================
    
    def reset_engine(self) -> None:
        """Reset the Triton context with full callbacks for counterexample processing."""
        self.ctx.reset()
        self.ctx.setSolver(self.solver)
        self.ctx.addCallback(CALLBACK.GET_CONCRETE_MEMORY_VALUE, self.readMemCallback)
        self.ctx.addCallback(CALLBACK.GET_CONCRETE_REGISTER_VALUE, self.readRegCallback)
        self.ctx.addCallback(CALLBACK.SET_CONCRETE_MEMORY_VALUE, self.writeMemCallback)
        self.ctx.setMode(MODE.MEMORY_ARRAY, True)
        if self.stack_array:
            self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)
    
    def _prepare_context_for_parsing(self) -> None:
        """
        Prepare context for parsing preconditions.
        
        This sets up the context without GET_CONCRETE_MEMORY_VALUE callback,
        which can interfere with ctx.getMemoryAst() when parsing spec files.
        """
        self.ctx.reset()
        self.ctx.setSolver(self.solver)
        # Note: We don't add GET_CONCRETE_MEMORY_VALUE callback here
        # because it interferes with ctx.getMemoryAst() used in spec parsing
        self.ctx.addCallback(CALLBACK.SET_CONCRETE_MEMORY_VALUE, self.writeMemCallback)
        self.ctx.setMode(MODE.MEMORY_ARRAY, True)
        if self.stack_array:
            self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)

    def symbolize_all_regs(self) -> None:
        """Make all registers symbolic."""
        blocked = self.arch_config.blocked_regs
        registers: List = sorted(self.ctx.getAllRegisters())
        for reg in registers:
            try:
                if reg.getName() not in blocked and reg.isMutable():
                    if reg.getId() == self.ctx.getParentRegister(reg).getId():
                        self.ctx.symbolizeRegister(reg, reg.getName())
            except TypeError:
                pass
    
    def symbolize_inputs(self, seed: dict) -> None:
        """Prepare context with seed values."""
        self.ctx.reset()
        self.ctx.setSolver(self.solver)
        self.ctx.addCallback(CALLBACK.SET_CONCRETE_MEMORY_VALUE, self.writeMemCallback)
        self.ctx.setMode(MODE.MEMORY_ARRAY, True)
        self.ctx.setAstRepresentationMode(AST_REPRESENTATION.PYTHON)
        if self.stack_array:
            self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)
        
        self.seed_ctxt(seed)
        self.symbolize_all_regs()
        # Note: Preconditions are now loaded on-demand via get_preconditions()
    
    def seed_ctxt(self, seed: dict) -> None:
        """Initialize context with seed values."""
        self.logger.debug(f"Seeding context with: {seed}")
        
        default_mem = seed.get(DEF_MEM_MODEL_PREFIX, 0x00)
        self.ctx.EA_setDefaultMemoryValue(default_mem)
        self.logger.debug(f"Default memory: {hex(default_mem)}")
        
        default_stack = seed.get(DEF_STACK_MODEL_PREFIX, 0x00)
        self.ctx.EA_setDefaultStackValue(default_stack)
        self.logger.debug(f"Default stack: {hex(default_stack)}")
        
        # Set registers first
        for k, v in seed.items():
            if not isinstance(k, str):
                self.logger.debug(f"Set register {k} to {v}")
                self.ctx.setConcreteRegisterValue(k, v)
        
        # Then set memory
        sp_reg = self.getRegisterByName(self.arch_config.stack_pointer_name)
        for k, v in seed.items():
            if isinstance(k, str) and k.startswith(MEM_MODEL_PREFIX):
                addr = int(k.replace(MEM_MODEL_PREFIX, "0x"), 16)
                self.ctx.EA_setOnlyConcreteMemoryValue(
                    MemoryAccess(addr, CPUSIZE.BYTE), v, False
                )
            elif isinstance(k, str) and k.startswith(STACK_MODEL_PREFIX):
                addr = int(k.replace(STACK_MODEL_PREFIX, "0x"), 16)
                mem_access = MemoryAccess(addr, CPUSIZE.BYTE)
                if sp_reg:
                    mem_access.setBaseRegister(sp_reg)
                self.ctx.EA_setOnlyConcreteMemoryValue(mem_access, v, False)
    
    # =========================================================================
    # Program Loading  
    # =========================================================================
    
    def loadProgram(self, path: str, directByte: bool = False) -> None:
        """Load program from path."""
        assert os.path.isfile(path), f"Not a file: {path}"
        
        # Handle assembly files
        if path.endswith('.s'):
            if path not in self.byte_cache:
                if not directByte:
                    byte, entry_addr = loadAsmFile(path, start=self.text_addr)
                else:
                    with open(path, 'rb') as f:
                        byte = f.read()
                    entry_addr = self.text_addr
                # Add return statement
                if self.arch == Architecture.X86_64:
                    ret_bytes = bytes([0xc3])  # RET for x86_64
                else:
                    ret_bytes = bytes([0xc0, 0x03, 0x5f, 0xd6])  # RET for AArch64
                byte += ret_bytes
                self.byte_cache[path] = (byte, entry_addr)
            program_bytes, self.entry_addr = self.byte_cache[path]
            self.ctx.EA_setOnlyConcreteMemoryAreaValue(self.entry_addr, program_bytes, False)
            return
        
        # Handle ELF files
        if lief is None:
            raise RuntimeError("lief library required for ELF parsing")
        
        try:
            binary = lief.parse(path)
        except Exception as e:
            raise RuntimeError(f"Failed to parse ELF: {path}: {e}") from e
        
        if binary is None:
            raise RuntimeError(f"Failed to parse binary: {path}")
        
        if self.entry_func:
            symbol = binary.get_symbol(self.entry_func)
            if symbol is None or symbol.value == 0:
                raise RuntimeError(f"Entry function {self.entry_func} not found")
            self.entry_addr = symbol.value
        else:
            self.entry_addr = binary.entrypoint
        
        # Load text sections
        text_sections = [
            s for s in binary.sections
            if s.name and s.name.startswith('.text') and s.size > 0
        ]
        text_sections.sort(key=lambda s: s.virtual_address)
        
        start_vma = text_sections[0].virtual_address
        end_vma = max(s.virtual_address + s.size for s in text_sections)
        total_size = end_vma - start_vma
        
        assembled = bytearray(total_size)
        for sec in text_sections:
            offset = sec.virtual_address - start_vma
            content = bytes(sec.content)
            assembled[offset:offset + len(content)] = content
        
        self.text_addr = start_vma
        self.ctx.EA_setOnlyConcreteMemoryAreaValue(self.text_addr, bytes(assembled), False)
        
        # Load rodata
        for sec in binary.sections:
            if sec.name and sec.name.startswith('.rodata') and sec.size > 0:
                vma = sec.virtual_address
                content = bytes(sec.content)
                self.ctx.EA_setOnlyConcreteMemoryAreaValue(vma, content, False)
                
                # Store rodata constraints for later recreation
                for i, byte_val in enumerate(content):
                    self.add_rodata_constraint(vma + i, byte_val)
    
    def init_ctxt(self, path: str) -> None:
        """Initialize context by loading program."""
        self.loadProgram(path, directByte=self.direct_byte)
    
    # =========================================================================
    # Main API Methods (Delegating to components)
    # =========================================================================
    
    @cache
    def symbolicExecution(self, path: str, tc_path: Optional[str] = None) -> List[Tuple]:
        """
        Perform symbolic execution.
        
        Args:
            path: Path to program
            tc_path: Optional path for test cases
            
        Returns:
            List of (reg_expr, memory, path_condition) tuples
        """
        # Extract rodata constraints from ELF for use in equivalence checking
        # This ensures the solver won't assign arbitrary values to read-only memory
        self._extract_rodata_constraints(path)
        
        # Create executor with current settings
        executor = SymbolicExecutor(
            arch=self.arch,
            logger=self.logger,
            time_tracker=self.time_tracker,
            cache_manager=self.cache_manager,
            loop_bound=self.loop_bound,
            call_bound=self.call_bound,
            solver_timeout=self.solver_timeout,
            stack_array=self.stack_array,
            use_simplify=self.use_simplify,
            direct_byte=self.direct_byte,
            entry_func=self.entry_func,
            text_addr=self.text_addr,
            ret_reg=self.ret_reg_name,
            solver='z3' if self.solver == SOLVER.Z3 else 'bitwuzla',
            case_per_path=self.case_per_path,
        )
        # Pass only the file path - executor will parse its own preconditions
        # (AST nodes from engine's context would be invalid in executor's context)
        executor.pre_cond_file = self._preCondFile
        
        # Execute without tc_path - we'll handle test case generation here
        results = executor.execute(path, tc_path=None)
        
        # Generate test cases with post-processing if requested
        if tc_path:
            test_cases = []
            for _, _, pc in results:
                test_cases.extend(self._generate_test_cases_with_postprocess(pc, path))
            self.logger.info(f"Dumping {len(test_cases)} test cases to {tc_path}")
            with open(tc_path, 'w') as f:
                json.dump(test_cases, f, indent=2)
        
        return results
    
    def _generate_test_cases_with_postprocess(self, path_cond, program_path: str) -> List[dict]:
        """Generate test cases for a path condition with post-processing."""
        # Reset context and symbolize registers
        self.reset_engine()
        self.symbolize_all_regs()
        
        # Get fresh preconditions for current context and combine with path condition
        ast = self.ctx.getAstContext()
        preconditions = self.get_preconditions()
        if preconditions:
            path_cond = ast.land([path_cond] + preconditions)
        
        models, status, solving_time = self.ctx.getModels(
            path_cond, limit=self.case_per_path, status=True, timeout=self.solver_timeout
        )
        
        if status == SOLVER_STATE.SAT:
            # Post-process each model
            return [self._postprocess_cex(self._regular_model(m), program_path, None) for m in models]
        elif status == SOLVER_STATE.TIMEOUT:
            self.logger.warning(f"Timeout generating test cases")
        
        return []
    
    def _load_preconditions_from_file(self) -> None:
        """Load preconditions from file - DEPRECATED, no-op for backward compatibility."""
        pass
    
    def checkResultEquivalence(self, result1: List, result2: List) -> Tuple[bool, Optional[dict]]:
        """
        Check equivalence of execution results.
        
        Args:
            result1: Results from program 1
            result2: Results from program 2
            
        Returns:
            Tuple of (is_equivalent, counterexample)
        """
        # Prepare context for parsing - without GET_CONCRETE_MEMORY_VALUE callback
        # which interferes with ctx.getMemoryAst() used in spec parsing
        self._prepare_context_for_parsing()
        self.symbolize_all_regs()
        
        # Create checker with fresh preconditions for the new context
        checker = EquivalenceChecker(
            ctx=self.ctx,
            arch=self.arch,
            logger=self.logger,
            time_tracker=self.time_tracker,
            cache_manager=self.cache_manager,
            solver_timeout=self.solver_timeout,
            use_simplify=self.use_simplify,
            verbose=self.verbose,
            stack_array=self.stack_array,
        )
        # get_preconditions() returns fresh AST nodes for the current context
        checker.pre_cond = self.get_preconditions()
        checker._first_run = self._first_run
        
        result, model = checker.check_equivalence(result1, result2)
        
        self._first_run = checker._first_run
        
        # Regularize the model while context still has symbolic variables
        if model:
            model = self._regular_model(model)
        
        return result, model
    
    def check2AsmEquivalence(
        self,
        path1: str,
        path2: str,
        cexPath: Optional[str] = None
    ) -> Tuple[Optional[bool], Optional[dict]]:
        """
        Check equivalence between two programs.
        
        Args:
            path1: Path to first program
            path2: Path to second program
            cexPath: Optional path for counterexample
            
        Returns:
            Tuple of (is_equivalent, counterexample)
        """
        self.time_tracker.clear()
        self.logger.info(f"==== Comparing {path1} and {path2} ====")
        
        # Execute first program
        with self.time_tracker.track_sym_exe():
            result1 = self.symbolicExecution(path1)

        # If no paths are found for the first program, skip the second to save time
        # and mark the result as unknown.
        if not result1:
            self.logger.warning("No execution result for program 1; marking result as UNKNOWN and skipping further checks.")
            self.time_tracker.show(self.logger)
            self.cache_manager.log_statistics(self.logger)
            return None, None
        
        # Execute second program  
        with self.time_tracker.track_sym_exe():
            result2 = self.symbolicExecution(path2)

        # If no paths are found for the second program, mark the result as unknown.
        if not result2:
            self.logger.warning("No execution result for program 2; marking result as UNKNOWN.")
            self.time_tracker.show(self.logger)
            self.cache_manager.log_statistics(self.logger)
            return None, None
        
        # Check equivalence
        with self.time_tracker.track_eq_check():
            result, model = self.checkResultEquivalence(result1, result2)
        
        # Dump counterexample if needed
        if cexPath and not result and model:
            self._dump_counterexample(model, path1, path2, cexPath)
        
        # Log statistics
        self.time_tracker.show(self.logger)
        self.cache_manager.log_statistics(self.logger)
        
        return result, model
    
    def _dump_counterexample(self, model: dict, path1: str, path2: str, cexPath: str) -> None:
        """Process and dump counterexample."""
        self.logger.info(f"==== Dumping counterexample to {cexPath} ====")
        
        # Process the counterexample similar to original postProcess_cex
        regular_cex = self._postprocess_cex(model, path1, path2)
        
        with open(cexPath, 'w') as f:
            json.dump(regular_cex, f, indent=2)
    
    def _postprocess_cex(self, cex: dict, path1: str, path2: Optional[str]) -> dict:
        """
        Process counterexample to extract register and memory values.
        
        This collects all read/written memory addresses and regularizes the 
        counterexample for output.
        """
        used_mem = set()
        read_reg = set()
        
        def collect_used_addr():
            for mem_access in self.read_mem:
                size = mem_access.getSize()
                addr = mem_access.getAddress()
                for i in range(size):
                    byte_addr = (addr + i) & 0xffffffffffffffff
                    used_mem.add(byte_addr)
            for mem_access in self.write_mem:
                size = mem_access.getSize()
                addr = mem_access.getAddress()
                for i in range(size):
                    byte_addr = (addr + i) & 0xffffffffffffffff
                    used_mem.add(byte_addr)
        
        def collect_read_reg():
            for r in self.read_reg:
                read_reg.add(r.getName())
        
        def exec_cex(path):
            self.reset_engine()
            self._seed_context(cex)
            self.init_ctxt(path)
            self.clearAllRecord()
            self._emulate_with_seed()
        
        def run_and_collect(path):
            exec_cex(path)
            collect_used_addr()
            collect_read_reg()
        
        # Symbolize registers (for reading registers in execution)
        self.symbolize_all_regs()
        
        # The model is already regularized at this point
        # Just use it directly
        regular_model = cex
        
        # Run both programs to collect memory usage
        run_and_collect(path1)
        if path2:
            run_and_collect(path2)
        
        # Build regularized counterexample
        rand_mem_flag = "rand_memory"
        regular_cex = {"flag": {rand_mem_flag: True}}
        default_mem_value = regular_model.get(DEF_MEM_MODEL_PREFIX, 0x00)
        
        # Process model entries
        for k, v in list(regular_model.items()):
            if isinstance(k, str) and k.startswith(MEM_MODEL_PREFIX):
                real_addr = int(k[len(MEM_MODEL_PREFIX):], base=16)
                if real_addr in used_mem:
                    regular_cex[k] = v
                else:
                    self.logger.debug(f"Cex generation: filtered unused mem: {k}: {v}")
            elif isinstance(k, str) and k.startswith(STACK_MODEL_PREFIX):
                regular_cex[k] = v
            elif isinstance(k, str) and k.startswith(DEF_MEM_MODEL_PREFIX):
                regular_cex["flag"][rand_mem_flag] = False
            elif isinstance(k, str) and k.startswith(DEF_STACK_MODEL_PREFIX):
                pass  # ignore
            else:
                # Register
                if hasattr(k, 'getName'):
                    reg_name = k.getName()
                else:
                    reg_name = str(k)
                regular_cex[REG_PREFFIX + reg_name] = v
                read_reg.discard(reg_name)
        
        # Default register values
        read_reg.discard("pc")
        for reg_name in read_reg:
            regular_cex[REG_PREFFIX + reg_name] = 0
        
        # Regularize memory
        for addr in used_mem:
            zero_cnt = 16 - len(hex(addr)[2:])
            if self.solver == SOLVER.Z3:
                key = MEM_MODEL_PREFIX + ('0' * zero_cnt) + hex(addr)[2:]
            elif self.solver == SOLVER.BITWUZLA:
                key = MEM_MODEL_PREFIX + hex(addr)[2:]
            else:
                key = MEM_MODEL_PREFIX + hex(addr)[2:]
            
            if key not in regular_cex:
                self.logger.debug(f"Adding cex model: default read memory {hex(addr)} to {default_mem_value}")
                regular_cex[key] = default_mem_value
        
        # Remove zero registers
        regular_cex.pop(REG_PREFFIX + "xzr", None)
        regular_cex.pop(REG_PREFFIX + "wzr", None)
        
        return regular_cex
    
    def _seed_context(self, seed: dict) -> None:
        """Seed registers and memory from a seed dictionary."""
        self.logger.debug(f"init seed... Seed: {seed}")
        
        # Set default values
        default_mem_value = seed.get(DEF_MEM_MODEL_PREFIX, 0x00)
        self.ctx.EA_setDefaultMemoryValue(default_mem_value)
        default_stack_value = seed.get(DEF_STACK_MODEL_PREFIX, 0x00)
        self.ctx.EA_setDefaultStackValue(default_stack_value)
        
        # Set registers first
        for k, v in list(seed.items()):
            if not isinstance(k, str):
                # Check if it's a Register object
                if hasattr(k, 'getId'):
                    self.logger.debug(f"set register {k} to {v}")
                    self.ctx.setConcreteRegisterValue(k, v)
                elif isinstance(k, int):
                    # It might be a symbolic variable ID
                    try:
                        sym_var = self.ctx.getSymbolicVariable(k)
                        if sym_var.getType() == SYMBOLIC.REGISTER_VARIABLE:
                            reg = self.ctx.getRegister(sym_var.getOrigin())
                            self.logger.debug(f"set register {reg} to {v}")
                            val = v if isinstance(v, int) else v.getValue()
                            self.ctx.setConcreteRegisterValue(reg, val)
                    except:
                        pass
        
        # Set memory
        for k, v in list(seed.items()):
            if isinstance(k, str) and k.startswith(MEM_MODEL_PREFIX):
                address = int(k.replace(MEM_MODEL_PREFIX, "0x"), 16)
                self.ctx.EA_setOnlyConcreteMemoryValue(MemoryAccess(address, CPUSIZE.BYTE), v, False)
                self.logger.debug(f"setting memory address {hex(address)} to {hex(v)}")
            elif isinstance(k, str) and k.startswith(STACK_MODEL_PREFIX):
                address = int(k.replace(STACK_MODEL_PREFIX, "0x"), 16)
                mem_access = MemoryAccess(address, CPUSIZE.BYTE)
                mem_access.setBaseRegister(self.ctx.registers.sp)
                self.ctx.EA_setOnlyConcreteMemoryValue(mem_access, v, False)
                self.logger.debug(f"setting stack address {hex(address)} to {hex(v)}")
    
    def _emulate_with_seed(self) -> None:
        """Emulate with seeded context - concrete execution."""
        # Set PC to entry address
        self.ctx.setConcreteRegisterValue(self.ctx.registers.pc, self.entry_addr)
        pc = self.ctx.getConcreteRegisterValue(self.ctx.registers.pc)
        while pc != 0:
            inst = Instruction(pc, self.ctx.getConcreteMemoryAreaValue(pc, 16))
            try:
                self.ctx.processing(inst)
            except Exception as e:
                self.logger.debug(f"Emulation error at {hex(pc)}: {e}")
                break
            if self._is_ret_instruction(inst):
                break
            pc = self.ctx.getConcreteRegisterValue(self.ctx.registers.pc)
    
    def _regular_model(self, model: dict) -> dict:
        """Convert solver model to regularized dictionary.
        
        The input model is a dictionary where keys are symbolic variable IDs (integers)
        and values are triton SolverModel objects that contain variable alias and value.
        """
        regular = {}
        for k, v in model.items():
            if isinstance(k, str):
                # Already a string key
                val = v if isinstance(v, int) else v.getValue()
                regular[k] = val
            elif isinstance(k, int):
                # It's a symbolic variable ID
                val = v if isinstance(v, int) else v.getValue()
                
                # First try to get alias from the SolverModel value
                if hasattr(v, 'getVariable'):
                    var = v.getVariable()
                    alias = var.getAlias()
                    # Check if it's a register by trying to get it
                    try:
                        reg = self.ctx.getRegister(alias)
                        regular[reg] = val
                    except:
                        # Not a register, use alias as string key
                        regular[alias] = val
                else:
                    # Fallback: try to look up in context
                    try:
                        sym_var = self.ctx.getSymbolicVariable(k)
                        if sym_var.getType() == SYMBOLIC.REGISTER_VARIABLE:
                            reg = self.ctx.getRegister(sym_var.getOrigin())
                            regular[reg] = val
                        else:
                            regular[sym_var.getAlias()] = val
                    except Exception as e:
                        self.logger.debug(f"Error regularizing model key {k}: {e}")
                        regular[k] = val
            else:
                # Might be a Register or other object
                val = v if isinstance(v, int) else v.getValue()
                regular[k] = val
        return regular
    
    def _is_ret_instruction(self, inst) -> bool:
        """Check if instruction is a return instruction."""
        if self.arch == Architecture.X86_64:
            return inst.getType() == OPCODE.X86.RET
        else:  # AArch64
            return inst.getType() == OPCODE.AARCH64.RET
    
    def dumpCexToJson(self, cex: dict, outputPath: str) -> None:
        """Dump counterexample to JSON file."""
        with open(outputPath, 'w') as f:
            json.dump(cex, f, indent=2)
    
    def explainCounterexample(
        self,
        program1_path: str,
        program2_path: str,
        counterexample: dict,
        show_instructions: bool = False,
        output_format: str = "text",
        return_reg_only: bool = True
    ) -> str:
        """
        Explain why a counterexample causes inequivalence between two programs.
        
        This method uses a sandbox to concretely execute both programs with
        the counterexample inputs and compare their output states.
        
        Args:
            program1_path: Path to first program
            program2_path: Path to second program
            counterexample: Counterexample dictionary from equivalence checking
            show_instructions: If True, include instruction traces
            output_format: "text" for human-readable, "json" for structured output
            return_reg_only: If True, only show return register difference (default True)
            
        Returns:
            Explanation string showing input state and output differences
            
        Example:
            result, cex = engine.check2AsmEquivalence(path1, path2)
            if not result and cex:
                print(engine.explainCounterexample(path1, path2, cex))
        """
        from .sandbox import Sandbox
        
        sandbox = Sandbox(
            arch=self.arch,
            text_addr=self.text_addr,
            logger=self.logger
        )
        
        # If return_reg_only, only compare the return register
        compare_regs = [self.ret_reg_name] if return_reg_only and self.ret_reg_name else None
        
        return sandbox.explain_counterexample(
            program1_path,
            program2_path,
            counterexample,
            entry_func=self.entry_func,
            compare_registers=compare_regs,
            record_instructions=show_instructions,
            output_format=output_format
        )


# Convenience function
def loadAsmFile(path: str, start=DEF_TEXT_ADDR, method=DEF_ASM_METHOD) -> Tuple[bytes, int]:
    """Load an assembly file to bytes."""
    byte_str, entry = asmFile2Byte(path=path, method=method, text=start)
    if byte_str:
        return bytes.fromhex(byte_str), entry
    else:
        print(f"ERROR: Failed to convert {path}")
        sys.exit(-1)
