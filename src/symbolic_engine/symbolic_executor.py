"""
Symbolic executor component for concolic execution.

This module provides the core symbolic/concolic execution functionality
that explores program paths and returns symbolic states (SMT formulas).
It is architecture-agnostic and works with both x86_64 and AArch64.
"""

from __future__ import annotations
from typing import Set, Tuple, Dict, List, Optional, Any
from functools import cache
import logging
import os
import sys
import json

from triton import (
    TritonContext, ARCH, Instruction, MemoryAccess,
    CPUSIZE, CALLBACK, MODE, SOLVER, SOLVER_STATE,
    AST_NODE, SYMBOLIC, AST_REPRESENTATION, #Register,
    # FIXME: currently triton does not support import Register, idk why
)

from .architecture import Architecture, get_arch_config, ArchConfig
from .logging_config import get_logging_manager
from .time_tracking import TimeTracker
from .cache_manager import CacheManager

# Import dependencies
try:
    from transformer import parse_formula_file
    from asm2byte import asmFile2Byte, asmStr2Byte, DEF_TEXT_ADDR
    from basicConfig import *
except ImportError:
    import os as _os
    _base_dir = _os.path.dirname(_os.path.abspath(__file__))
    sys.path.insert(0, _os.path.join(_base_dir, '..', 'preProcess'))
    sys.path.insert(0, _os.path.join(_base_dir, '..', 'specification'))
    from transformer import parse_formula_file
    from asm2byte import asmFile2Byte, asmStr2Byte, DEF_TEXT_ADDR
    from basicConfig import *

try:
    import lief
except ImportError:
    lief = None


class SymbolicExecutor:
    """
    Architecture-agnostic symbolic executor for concolic execution.
    
    This class performs symbolic/concolic execution on binary programs
    and returns symbolic states (register values, memory, path conditions)
    as SMT formulas.
    
    The executor supports:
    - Multiple architectures (x86_64, AArch64)
    - ELF binary loading
    - Assembly file loading
    - Path exploration with loop/call bounds
    - Test case generation
    """
    
    def __init__(
        self,
        arch: Architecture = Architecture.X86_64,
        logger: Optional[logging.Logger] = None,
        time_tracker: Optional[TimeTracker] = None,
        cache_manager: Optional[CacheManager] = None,
        # Execution bounds
        loop_bound: int = 4,
        call_bound: int = 4,
        solver_timeout: int = 0,
        # Options
        stack_array: bool = False,
        use_simplify: bool = True,
        direct_byte: bool = False,
        entry_func: Optional[str] = None,
        text_addr: int = DEF_TEXT_ADDR,
        ret_reg: Optional[str] = "__USE_DEFAULT__",  # Sentinel for "use default"
        solver: str = 'z3',
        case_per_path: int = 1,
    ):
        """
        Initialize the symbolic executor.
        
        Args:
            arch: Target architecture
            logger: Logger instance
            time_tracker: Time tracker instance
            cache_manager: Cache manager instance for path-related caching
            loop_bound: Maximum loop iterations
            call_bound: Maximum call depth
            solver_timeout: Solver timeout in milliseconds (0 = no timeout)
            stack_array: Use independent array for stack modeling
            use_simplify: Enable AST simplification
            direct_byte: Direct byte loading mode
            entry_func: Entry function name for ELF files
            text_addr: Base address for .text section
            ret_reg: Return register name (None = use architecture default)
            solver: SMT solver name ('z3' or 'bitwuzla')
            case_per_path: Number of test cases to generate per path
        """
        # Architecture configuration
        self.arch = arch
        self.arch_config: ArchConfig = get_arch_config(arch)
        
        # Logging and time tracking
        self._logger = logger or get_logging_manager().get_executor_logger()
        self.time_tracker = time_tracker or TimeTracker()
        
        # Cache manager (optional, for path-related optimizations)
        self.cache_manager = cache_manager
        
        # Execution bounds
        self.loop_bound = loop_bound
        self.call_bound = call_bound
        self.solver_timeout = solver_timeout
        self.case_per_path = case_per_path
        
        # Options
        self.stack_array = stack_array
        self.use_simplify = use_simplify
        self.direct_byte = direct_byte
        self.entry_func = entry_func
        self.text_addr = text_addr
        self.entry_addr = text_addr
        
        # Initialize Triton context
        self.ctx = TritonContext(self.arch_config.triton_arch)
        
        # Set return register
        # "__USE_DEFAULT__" means use architecture default
        # None means skip register checking
        # Any other string is validated as a register name
        if ret_reg == "__USE_DEFAULT__":
            self.ret_reg_name = self.arch_config.default_ret_reg
        else:
            self.ret_reg_name = ret_reg
        if self.ret_reg_name:
            self._validate_register(self.ret_reg_name)
        
        # Set solver
        self._set_solver(solver)
        
        # Caches and records
        self.byte_cache: Dict[str, Tuple[bytes, int]] = {}
        self.read_mem: Set[MemoryAccess] = set()
        self.write_mem: Set[MemoryAccess] = set()
        self.read_reg: Set = set()  # Set of Register objects
        
        # Preconditions
        self.pre_cond: List = []
        self.pre_cond_file: str = ""
        
        # Return statement bytes (architecture-specific constants)
        if self.arch == Architecture.X86_64:
            self._ret_bytes = b'\xc3'  # x86_64 ret opcode
        elif self.arch == Architecture.AARCH64:
            self._ret_bytes = b'\xc0\x03\x5f\xd6'  # AArch64 ret opcode (little-endian)
        else:
            raise ValueError(f"Unsupported architecture: {self.arch}")
    
    @property
    def logger(self) -> logging.Logger:
        """Get logger instance."""
        return self._logger
    
    def _validate_register(self, reg_name: str) -> bool:
        """Validate that a register name exists."""
        for reg in self.ctx.getAllRegisters():
            if reg.getName() == reg_name:
                return True
        self._logger.warning(f"Invalid register name: {reg_name}")
        return False
    
    def _set_solver(self, solver: str) -> None:
        """Set the SMT solver."""
        if solver == 'z3':
            self._logger.info("Set SMT solver to Z3.")
            self.solver = SOLVER.Z3
        elif solver == 'bitwuzla':
            self._logger.info("Set SMT solver to BITWUZLA.")
            self.solver = SOLVER.BITWUZLA
        else:
            self._logger.warning(f"Unknown solver: {solver}. Defaulting to Z3.")
            self.solver = SOLVER.Z3
        self.ctx.setSolver(self.solver)
    
    def get_register_by_name(self, reg_name: str) -> Optional[Any]:
        """Get a register object by name."""
        for reg in self.ctx.getAllRegisters():
            if reg.getName() == reg_name:
                return reg
        return None
    
    # =========================================================================
    # Memory/Register Callbacks
    # =========================================================================
    
    def _read_mem_callback(self, ctx: TritonContext, mem_access: MemoryAccess):
        """Callback to collect memory reads."""
        self.read_mem.add(mem_access)
    
    def _write_mem_callback(self, ctx: TritonContext, mem_access: MemoryAccess, value):
        """Callback to collect memory writes."""
        sp_name = self.arch_config.stack_pointer_name
        if not self.stack_array or \
            (not mem_access.getBaseRegister() or 
             mem_access.getBaseRegister().getName() != sp_name):
            self._logger.debug(f"Collect written memory {mem_access}")
            self.write_mem.add(mem_access)
    
    def _read_reg_callback(self, ctx: TritonContext, reg):
        """Callback to collect register reads."""
        self._logger.debug(f"Collect read reg {reg}")
        self.read_reg.add(ctx.getParentRegister(reg))
    
    def clear_mem_records(self) -> None:
        """Clear all memory records."""
        self.read_mem.clear()
        self.write_mem.clear()
    
    def clear_reg_records(self) -> None:
        """Clear all register records."""
        self.read_reg.clear()
    
    def clear_all_records(self) -> None:
        """Clear all memory and register records."""
        self.clear_mem_records()
        self.clear_reg_records()
    
    # =========================================================================
    # Context Management
    # =========================================================================
    
    def reset(self) -> None:
        """Reset the Triton context and configure callbacks."""
        self.ctx.reset()
        self.ctx.setSolver(self.solver)
        self.ctx.addCallback(CALLBACK.GET_CONCRETE_MEMORY_VALUE, self._read_mem_callback)
        self.ctx.addCallback(CALLBACK.GET_CONCRETE_REGISTER_VALUE, self._read_reg_callback)
        self.ctx.addCallback(CALLBACK.SET_CONCRETE_MEMORY_VALUE, self._write_mem_callback)
        self.ctx.setMode(MODE.MEMORY_ARRAY, True)
        if self.stack_array:
            self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)
    
    def symbolize_all_registers(self) -> None:
        """Make all registers symbolic."""
        blocked = self.arch_config.blocked_regs
        registers: List[Register] = sorted(self.ctx.getAllRegisters())
        for reg in registers:
            try:
                if reg.getName() not in blocked and reg.isMutable():
                    if reg.getId() == self.ctx.getParentRegister(reg).getId():
                        self.ctx.symbolizeRegister(reg, reg.getName())
            except TypeError:
                pass
    
    def symbolize_inputs(self, seed: dict) -> None:
        """Prepare context for symbolic execution with given seed."""
        self.ctx.reset()
        self.ctx.setSolver(self.solver)
        self.ctx.addCallback(CALLBACK.SET_CONCRETE_MEMORY_VALUE, self._write_mem_callback)
        self.ctx.setMode(MODE.MEMORY_ARRAY, True)
        if self.stack_array:
            self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
        self.ctx.setMode(MODE.SYMBOLIZE_LOAD, True)
        self.ctx.setMode(MODE.SYMBOLIZE_STORE, True)
        
        # Seed context
        self._seed_context(seed)
        
        # Symbolize registers
        self.symbolize_all_registers()
        
        # Reload preconditions - AST nodes are invalidated by ctx.reset()
        # so we need to re-parse them for the new context
        if self.pre_cond_file:
            self.pre_cond = []  # Clear old (now invalid) AST nodes
            self._load_preconditions()
    
    def _seed_context(self, seed: dict) -> None:
        """Initialize context with seed values."""
        self._logger.debug(f"Seeding context with: {seed}")
        
        # Set default memory value
        default_mem = seed.get(DEF_MEM_MODEL_PREFIX, 0x00)
        self.ctx.EA_setDefaultMemoryValue(default_mem)
        self._logger.debug(f"Default memory value: {hex(default_mem)}")
        
        # Set default stack value
        default_stack = seed.get(DEF_STACK_MODEL_PREFIX, 0x00)
        self.ctx.EA_setDefaultStackValue(default_stack)
        self._logger.debug(f"Default stack value: {hex(default_stack)}")
        
        # Set registers first
        for k, v in seed.items():
            if not isinstance(k, str):
                self._logger.debug(f"Set register {k} to {v}")
                self.ctx.setConcreteRegisterValue(k, v)
        
        # Then set memory
        for k, v in seed.items():
            if isinstance(k, str) and k.startswith(MEM_MODEL_PREFIX):
                addr = int(k.replace(MEM_MODEL_PREFIX, "0x"), 16)
                self.ctx.EA_setOnlyConcreteMemoryValue(
                    MemoryAccess(addr, CPUSIZE.BYTE), v, False
                )
                self._logger.debug(f"Set memory {hex(addr)} = {hex(v)}")
            elif isinstance(k, str) and k.startswith(STACK_MODEL_PREFIX):
                addr = int(k.replace(STACK_MODEL_PREFIX, "0x"), 16)
                mem_access = MemoryAccess(addr, CPUSIZE.BYTE)
                sp_reg = self.get_register_by_name(self.arch_config.stack_pointer_name)
                if sp_reg:
                    mem_access.setBaseRegister(sp_reg)
                self.ctx.EA_setOnlyConcreteMemoryValue(mem_access, v, False)
                self._logger.debug(f"Set stack {hex(addr)} = {hex(v)}")
    
    def _load_preconditions(self) -> None:
        """Load preconditions from file."""
        if self.pre_cond_file:
            self.pre_cond = parse_formula_file(self.pre_cond_file, self.ctx)
    
    # =========================================================================
    # Program Loading
    # =========================================================================
    
    def load_asm_file(self, path: str) -> Tuple[bytes, int]:
        """
        Load an assembly file and convert to bytes.
        
        Args:
            path: Path to assembly file
            
        Returns:
            Tuple of (bytes, entry_address)
        """
        if not self.direct_byte:
            byte_str, entry = asmFile2Byte(path=path, method=DEF_ASM_METHOD, text=self.text_addr)
            if byte_str:
                return bytes.fromhex(byte_str), entry
            else:
                raise RuntimeError(f"Failed to convert {path}")
        else:
            with open(path, 'rb') as f:
                return f.read(), self.text_addr
    
    def load_elf(self, path: str) -> None:
        """
        Load an ELF binary.
        
        Args:
            path: Path to ELF file
        """
        if lief is None:
            raise RuntimeError("lief library not available")
        
        try:
            binary = lief.parse(path)
        except Exception as e:
            raise RuntimeError(f"Failed to parse ELF: {path}: {e}") from e
        
        # Determine entry point
        if self.entry_func:
            symbol = binary.get_symbol(self.entry_func)
            if symbol is None or symbol.value == 0:
                raise RuntimeError(f"Entry function {self.entry_func} not found")
            self.entry_addr = symbol.value
        else:
            self.entry_addr = binary.entrypoint
        
        # Load .text sections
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
        
        # Load .rodata sections (read-only data)
        for sec in binary.sections:
            if sec.name and sec.name.startswith('.rodata') and sec.size > 0:
                vma = sec.virtual_address
                content = bytes(sec.content)
                self.ctx.EA_setOnlyConcreteMemoryAreaValue(vma, content, False)
                
                # Add verification conditions for constants
                ast = self.ctx.getAstContext()
                for i, byte_val in enumerate(content):
                    mem_ast = self.ctx.getMemoryAst(MemoryAccess(vma + i, CPUSIZE.BYTE))
                    self.pre_cond.append(ast.equal(mem_ast, ast.bv(byte_val, 8)))
        
        # Load .data sections (initialized global/static variables)
        for sec in binary.sections:
            if sec.name and sec.name == '.data' and sec.size > 0:
                vma = sec.virtual_address
                content = bytes(sec.content)
                self.ctx.EA_setOnlyConcreteMemoryAreaValue(vma, content, False)
                self._logger.debug(f"Loaded .data section: 0x{vma:x} - 0x{vma + len(content):x} ({len(content)} bytes)")
        
        # Load .bss sections (uninitialized global/static variables - zero initialized)
        for sec in binary.sections:
            if sec.name and sec.name == '.bss' and sec.size > 0:
                vma = sec.virtual_address
                # .bss is zero-initialized at load time
                zero_content = bytes(sec.size)
                self.ctx.EA_setOnlyConcreteMemoryAreaValue(vma, zero_content, False)
                self._logger.debug(f"Loaded .bss section: 0x{vma:x} - 0x{vma + sec.size:x} ({sec.size} bytes, zero-initialized)")
    
    def load_program(self, path: str) -> None:
        """
        Load a program (ELF or assembly) from path.
        
        Args:
            path: Path to program file
        """
        assert os.path.isfile(path), f"Not a file: {path}"
        
        if path.endswith('.s'):
            # Assembly file
            if path not in self.byte_cache:
                program_bytes, entry = self.load_asm_file(path)
                program_bytes += self._ret_bytes
                self.byte_cache[path] = (program_bytes, entry)
            
            program_bytes, self.entry_addr = self.byte_cache[path]
            self.ctx.EA_setOnlyConcreteMemoryAreaValue(self.entry_addr, program_bytes, False)
        
        elif path.endswith('.elf'):
            self.load_elf(path)
        
        else:
            # Try to load as ELF
            self.load_elf(path)
    
    # =========================================================================
    # Symbolic Execution
    # =========================================================================
    
    def emulate(self) -> Optional[Tuple[Any, Any, Any]]:
        """
        Execute one path symbolically.
        
        Returns:
            Tuple of (ret_reg_expr, memory_ast, path_condition) or None if bounds exceeded
        """
        pc = self.entry_addr
        stack_depth = 1
        frame_visit = [{}]  # Stack of address visit counts per frame
        
        ip_name = self.arch_config.instruction_pointer_name
        ip_reg = self.get_register_by_name(ip_name)
        max_instr_size = self.arch_config.max_instruction_size
        
        while pc and stack_depth:
            # Check if memory is defined
            if not self.ctx.isConcreteMemoryValueDefined(pc, 1):
                self._logger.warning(f"Uninitialized memory at {hex(pc)}, dropping path")
                return None
            
            # Track visits for loop detection
            addr_visit = frame_visit[-1]
            addr_visit[pc] = addr_visit.get(pc, 0) + 1
            if addr_visit[pc] > self.loop_bound:
                self._logger.warning(f"Loop bound reached at {hex(pc)}")
                return None
            
            # Fetch and execute instruction
            opcode = self.ctx.getConcreteMemoryAreaValue(pc, max_instr_size, False)
            instr = Instruction(pc, opcode)
            self.ctx.processing(instr)
            instr_str = instr.getDisassembly()
            
            self._logger.debug(f"{instr}")
            
            # Handle calls (architecture-specific)
            if self._is_call_instruction(instr_str):
                stack_depth += 1
                if stack_depth > self.call_bound:
                    self._logger.warning(f"Call bound reached")
                    return None
                frame_visit.append({})
            
            # Handle returns
            elif self._is_ret_instruction(opcode):
                stack_depth -= 1
                frame_visit.pop()
            
            # Update PC
            pc = self.ctx.getConcreteRegisterValue(ip_reg)
        
        # Get results
        path_cond = self.ctx.getPathPredicate()
        
        ret_reg = None
        if self.ret_reg_name:
            reg = self.get_register_by_name(self.ret_reg_name)
            if reg:
                sym_reg = self.ctx.getSymbolicRegister(reg)
                if sym_reg:
                    ret_reg = sym_reg.getAst()
        
        memory_ast = self.ctx.EA_getMemoryArrayAst()
        
        return ret_reg, memory_ast, path_cond
    
    def _is_call_instruction(self, disasm: str) -> bool:
        """Check if instruction is a call."""
        if self.arch == Architecture.X86_64:
            return disasm.startswith("call ")
        elif self.arch == Architecture.AARCH64:
            return disasm.startswith("bl ") or disasm.startswith("blr ")
        return False
    
    def _is_ret_instruction(self, opcode: bytes) -> bool:
        """Check if instruction is a return."""
        return opcode[:len(self._ret_bytes)] == self._ret_bytes
    
    def generate_new_inputs(self, visited_branches: Set[int]) -> List[dict]:
        """
        Generate new inputs by exploring untaken branches.
        
        Uses caching optimizations when cache_manager is available:
        - Unsat core cache: Skip branches with unsat subsets
        - Redundant cache: Reuse previous SAT/UNSAT results
        
        Args:
            visited_branches: Set of already visited branch hashes
            
        Returns:
            List of new seed dictionaries
        """
        ast = self.ctx.getAstContext()
        inputs = []
        pco = self.ctx.getPathConstraints()
        prev_constraints = ast.equal(ast.bvtrue(), ast.bvtrue())
        
        cm = self.cache_manager
        
        for pc in pco:
            if pc.isMultipleBranches():
                for branch in pc.getBranchConstraints():
                    if not branch['isTaken']:
                        constraint = ast.land([prev_constraints, branch['constraint']] + self.pre_cond)
                        h = constraint.getHash()
                        
                        if h not in visited_branches:
                            visited_branches.add(h)
                            
                            # Check unsat core cache - skip if we know constraint is unsat
                            if cm and cm.use_unsat_core_cache:
                                constraint_hashes = self._get_constraint_hashes(constraint)
                                hit, _ = cm.unsat_core_cache.query_subset(constraint_hashes)
                                if hit:
                                    self._logger.debug("Unsat core cache hit - skipping branch")
                                    continue
                            
                            # Check redundant cache for cached SAT/UNSAT result
                            if cm and cm.use_redundant_cache:
                                hit, cached_result = cm.redundant_cache.get(h)
                                if hit:
                                    self._logger.debug(f"Redundant cache hit: {cached_result}")
                                    if not cached_result:  # UNSAT
                                        continue
                            
                            self._logger.debug(f"Solving branch constraint...")
                            
                            model, status, solving_time = self.ctx.getModel(
                                constraint, status=True, timeout=self.solver_timeout
                            )
                            
                            if status == SOLVER_STATE.TIMEOUT:
                                raise TimeoutError(f"Timeout ({solving_time}ms) for seed generation")
                            
                            # Cache the result
                            if cm and cm.use_redundant_cache:
                                cm.redundant_cache.put(h, status == SOLVER_STATE.SAT)
                            
                            # Cache unsat core if available
                            if status == SOLVER_STATE.UNSAT and cm and cm.use_unsat_core_cache:
                                # Store full constraint set as unsat
                                constraint_hashes = self._get_constraint_hashes(constraint)
                                cm.unsat_core_cache.put(constraint_hashes)
                            
                            seed = self._model_to_seed(model)
                            if seed:
                                inputs.append(seed)
            
            prev_constraints = ast.land([prev_constraints, pc.getTakenPredicate()])
        
        self.ctx.clearPathConstraints()
        self.write_mem.clear()
        
        return inputs
    
    def _get_constraint_hashes(self, constraint) -> Set[int]:
        """Extract hashes of individual constraints from a LAND node."""
        hashes = set()
        if constraint.getType() == AST_NODE.LAND:
            for child in constraint.getChildren():
                hashes.update(self._get_constraint_hashes(child))
        else:
            hashes.add(constraint.getHash())
        return hashes
    
    def generate_init_seed(self) -> List[dict]:
        """
        Generate initial seed for symbolic execution.
        
        Returns:
            List containing initial seed dictionary
        """
        # Default seed with argument register
        arg_reg = self.get_register_by_name(self.arch_config.default_arg_reg)
        init_seed = [{arg_reg: self.arch_config.default_arg_value}]
        
        # Check preconditions
        if not self.pre_cond and self.pre_cond_file:
            # Set up context for parsing preconditions
            # MODE.MEMORY_ARRAY is required for proper memory access parsing
            self.ctx.setMode(MODE.MEMORY_ARRAY, True)
            if self.stack_array:
                self.ctx.setMode(MODE.EA_STACK_ARRAY, True)
            self.symbolize_all_registers()
            self._load_preconditions()
        
        if self.pre_cond:
            ast = self.ctx.getAstContext()
            dummy = [ast.equal(ast.bvtrue(), ast.bvtrue())]
            constraint = ast.land(dummy + self.pre_cond)
            
            self._logger.debug(f"Solving precondition constraint...")
            model, status, _ = self.ctx.getModel(constraint, status=True, timeout=self.solver_timeout)
            
            if status == SOLVER_STATE.SAT:
                seed = self._model_to_seed(model)
                if seed:
                    init_seed = [seed]
            elif status == SOLVER_STATE.UNSAT:
                self._logger.warning(f"Precondition is unsatisfiable")
                return []
            elif status == SOLVER_STATE.TIMEOUT:
                raise TimeoutError(f"Timeout solving precondition")
        
        return init_seed
    
    def _model_to_seed(self, model: dict, use_register_names: bool = False) -> dict:
        """Convert solver model to seed dictionary.
        
        Args:
            model: Solver model dictionary
            use_register_names: If True, use register names as keys (for JSON serialization)
        """
        seed = {}
        for k, v in model.items():
            try:
                sym_var = self.ctx.getSymbolicVariable(k)
                if sym_var.getType() == SYMBOLIC.REGISTER_VARIABLE:
                    reg = self.ctx.getRegister(sym_var.getOrigin())
                    key = reg.getName() if use_register_names else reg
                    seed[key] = v.getValue()
                else:
                    seed[sym_var.getAlias()] = v.getValue()
            except TypeError as e:
                self._logger.debug(f"Model conversion error: {e}")
                if "dead" in str(e).lower():
                    reg = self.ctx.getRegister(v.getVariable().getAlias())
                    key = reg.getName() if use_register_names else reg
                    seed[key] = v.getValue()
                else:
                    seed[v.getVariable().getAlias()] = v.getValue()
        return seed
    
    @cache
    def execute(self, path: str, tc_path: Optional[str] = None) -> List[Tuple]:
        """
        Perform full symbolic execution to explore all paths.
        
        Args:
            path: Path to program
            tc_path: Optional path to dump test cases
            
        Returns:
            List of (ret_reg_expr, memory, path_condition) tuples
        """
        self.clear_all_records()
        self._logger.info(f"==== Executing {path} ====")
        
        worklist = self.generate_init_seed()
        visited_branches: Set[int] = set()
        generated: List[dict] = []
        results: List[Tuple] = []
        path_hashes: Set[int] = set()
        path_conditions: List = []
        
        while worklist:
            seed = worklist.pop(0)
            self._logger.debug(f"Executing with seed: {seed}")
            
            self.symbolize_inputs(seed)
            self.load_program(path)
            
            result = self.emulate()
            if result is not None:
                _, _, pc = result
                pc_hash = pc.getHash()
                if pc_hash not in path_hashes:
                    results.append(result)
                    path_hashes.add(pc_hash)
                    path_conditions.append(pc)
            else:
                self._logger.warning("Execution bound reached, skipping path")
            
            generated.append(dict(seed))
            
            new_inputs = self.generate_new_inputs(visited_branches)
            for inp in new_inputs:
                if inp not in generated and inp not in worklist:
                    worklist.append(dict(inp))
        
        self._logger.info(f"===== Done. Paths found: {len(results)} =====")
        
        # Generate test cases if requested
        if tc_path and path_conditions:
            test_cases = []
            for pc in path_conditions:
                test_cases.extend(self._generate_test_cases(pc, path))
            self._logger.info(f"Dumping {len(test_cases)} test cases to {tc_path}")
            with open(tc_path, 'w') as f:
                json.dump(test_cases, f, indent=2)
        
        return results
    
    def _generate_test_cases(self, path_cond, program_path: str) -> List[dict]:
        """Generate test cases for a path condition."""
        if not self.pre_cond and self.pre_cond_file:
            self._load_preconditions()
        
        ast = self.ctx.getAstContext()
        if self.pre_cond:
            path_cond = ast.land([path_cond] + self.pre_cond)
        
        models, status, solving_time = self.ctx.getModels(
            path_cond, limit=self.case_per_path, status=True, timeout=self.solver_timeout
        )
        
        if status == SOLVER_STATE.SAT:
            return [self._model_to_seed(m, use_register_names=True) for m in models]
        elif status == SOLVER_STATE.TIMEOUT:
            self._logger.warning(f"Timeout generating test cases")
        
        return []
