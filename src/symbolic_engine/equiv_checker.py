"""
Equivalence checker component for comparing program behaviors.

This module provides the equivalence checking functionality that compares
symbolic execution results from two programs to determine if they are
semantically equivalent.
"""

from __future__ import annotations
from typing import Set, Tuple, Dict, List, Optional, Any
from functools import cache
import logging
import resource
import sys

from triton import (
    TritonContext, ARCH, MemoryAccess,
    CPUSIZE, SOLVER, SOLVER_STATE, SYMBOLIC, AST_NODE,
)

from .architecture import Architecture, get_arch_config, ArchConfig
from .logging_config import get_logging_manager
from .time_tracking import TimeTracker
from .cache_manager import CacheManager

# Import dependencies
try:
    from basicConfig import *
except ImportError:
    import os as _os
    _base_dir = _os.path.dirname(_os.path.abspath(__file__))
    sys.path.insert(0, _os.path.join(_base_dir, '..', 'specification'))
    from basicConfig import *


class EquivalenceChecker:
    """
    Equivalence checker for comparing program symbolic execution results.
    
    This class takes symbolic execution results (register values, memory states,
    path conditions) from two programs and determines if they are equivalent
    under all possible inputs satisfying the path conditions.
    
    Features:
    - Multiple caching optimizations
    - Model reuse and generalization
    - Timeout handling
    - Counterexample generation
    """
    
    def __init__(
        self,
        ctx: TritonContext,
        arch: Architecture = Architecture.X86_64,
        logger: Optional[logging.Logger] = None,
        time_tracker: Optional[TimeTracker] = None,
        cache_manager: Optional[CacheManager] = None,
        # Options
        solver_timeout: int = 0,
        use_simplify: bool = True,
        verbose: bool = False,
        stack_array: bool = False,
    ):
        """
        Initialize the equivalence checker.
        
        Args:
            ctx: Triton context for AST operations
            arch: Target architecture
            logger: Logger instance
            time_tracker: Time tracker instance
            cache_manager: Cache manager instance
            solver_timeout: Solver timeout in milliseconds
            use_simplify: Enable AST simplification
            verbose: Verbose output
            stack_array: Stack array mode enabled
        """
        self.ctx = ctx
        self.arch = arch
        self.arch_config: ArchConfig = get_arch_config(arch)
        
        self._logger = logger or get_logging_manager().get_checker_logger()
        self.time_tracker = time_tracker or TimeTracker()
        self.cache_manager = cache_manager or CacheManager()
        
        self.solver_timeout = solver_timeout
        self.use_simplify = use_simplify
        self.verbose = verbose
        self.stack_array = stack_array
        
        # Preconditions
        self.pre_cond: List = []
        
        # Solver setting
        self.solver = ctx.getSolver()
        
        # First run flag for path caching
        self._first_run = True
        
        # Dummy variables for path caching
        self._dummy_reg = None
        self._dummy_mem = None
    
    @property
    def logger(self) -> logging.Logger:
        """Get logger instance."""
        return self._logger
    
    # =========================================================================
    # AST Utilities
    # =========================================================================
    
    class WrapperAstNode:
        """Wrapper for AST nodes to enable caching with proper hash/equality."""
        def __init__(self, node):
            self.node = node
        def __hash__(self):
            return self.node.getHash()
        def __eq__(self, other):
            return isinstance(other, self.__class__) and self.node.equalTo(other.node)
        def __getattr__(self, attr):
            return getattr(self.node, attr)
    
    @cache
    def _simplify_cached(self, wrapped: WrapperAstNode) -> int:
        """Simplify an AST node with caching."""
        start = resource.getrusage(resource.RUSAGE_THREAD)
        result = self.ctx.EA_simplify(wrapped.node)
        end = resource.getrusage(resource.RUSAGE_THREAD)
        
        self.time_tracker.record_simplify_time(
            end.ru_utime - start.ru_utime,
            end.ru_stime - start.ru_stime
        )
        
        return result
    
    def simplify_ast(self, ast) -> int:
        """Simplify an AST node."""
        if not self.use_simplify:
            return ast.getHash()
        return self._simplify_cached(self.WrapperAstNode(ast))
    
    def split_land_node(self, node) -> List:
        """Split a LAND (logical AND) node into its children."""
        if node.getType() == AST_NODE.LAND:
            result = []
            for child in node.getChildren():
                result.extend(self.split_land_node(child))
            return result
        return [node]
    
    # =========================================================================
    # Constraint Solving
    # =========================================================================
    
    def _solve(self, constraint_list: List) -> Tuple[bool, Optional[dict]]:
        """
        Solve a constraint list.
        
        Args:
            constraint_list: List of AST constraints
            
        Returns:
            Tuple of (is_sat, model or None)
        """
        ast = self.ctx.getAstContext()
        constraint_list = constraint_list + self.pre_cond
        constraint = ast.land(constraint_list)
        
        # Check trivial cache
        if self.cache_manager.use_trivial_cache:
            h = self.simplify_ast(constraint)
            hit, model = self.cache_manager.trivial_cache.get(h)
            if hit:
                self._logger.info(f"TC hit: {model is not None}")
                return model is not None, model
            self._logger.info("TC miss.")
        
        # Split and deduplicate constraints
        constraint_list = self.split_land_node(constraint)
        simplified_hashes = {}
        for node in constraint_list:
            h = self.simplify_ast(node)
            simplified_hashes.setdefault(h, node)
        constraint_list = list(simplified_hashes.values())
        hash_list = list(simplified_hashes.keys())
        
        # Check unsat core cache
        if self.cache_manager.use_unsat_core_cache:
            hit, _ = self.cache_manager.unsat_core_cache.query_subset(hash_list)
            if hit:
                self._logger.info("UC hit.")
                return False, None
            self._logger.info("UC miss.")
        
        # Solve
        self._logger.debug(f"Solving constraint...")
        
        start = resource.getrusage(resource.RUSAGE_THREAD)
        
        if self.cache_manager.use_unsat_core_cache:
            model, core, status, solving_time = self.ctx.getModelwithCore(
                constraint_list, status=True, timeout=self.solver_timeout
            )
        else:
            model, status, solving_time = self.ctx.getModel_list(
                constraint_list, status=True, timeout=self.solver_timeout
            )
            core = None
        
        end = resource.getrusage(resource.RUSAGE_THREAD)
        self.time_tracker.record_solver_time(
            end.ru_utime - start.ru_utime,
            end.ru_stime - start.ru_stime,
            solving_time
        )
        
        if self.verbose:
            self._logger.info(f"Solver time: {solving_time}ms, status: {status}")
        
        # Handle result
        result_model = None
        is_sat = False
        
        if status == SOLVER_STATE.SAT:
            if not model:
                self._logger.info("Any value satisfies this constraint.")
            else:
                self._logger.info(f"SAT model: {model}")
            is_sat, result_model = True, model
            
        elif status == SOLVER_STATE.TIMEOUT:
            raise TimeoutError(f"Solver timeout ({solving_time}ms)")
            
        elif status == SOLVER_STATE.UNKNOWN:
            raise RuntimeError(f"Solver returned unknown")
            
        elif status == SOLVER_STATE.OUTOFMEM:
            self._logger.warning("Solver out of memory")
            
        elif status == SOLVER_STATE.UNSAT:
            if self.cache_manager.use_unsat_core_cache and core:
                core_hash = [hash_list[i] for i in core]
                self.cache_manager.unsat_core_cache.put(core_hash)
        
        # Update trivial cache
        if self.cache_manager.use_trivial_cache:
            h = self.simplify_ast(constraint)
            self.cache_manager.trivial_cache.put(h, result_model)
        
        return is_sat, result_model
    
    def check_redundant(self, cond) -> bool:
        """
        Check if a condition is satisfiable using caching.
        
        Args:
            cond: Path condition AST
            
        Returns:
            True if satisfiable, False otherwise
        """
        # Check redundant cache
        if self.cache_manager.use_redundant_cache:
            h = self.simplify_ast(cond)
            hit, sat = self.cache_manager.redundant_cache.get(h)
            if hit:
                self._logger.info(f"RC hit: {sat}")
                return sat
        
        # Split and deduplicate
        cond_list = self.split_land_node(cond)
        simplified_hashes = {}
        for node in cond_list:
            h = self.simplify_ast(node)
            simplified_hashes.setdefault(h, node)
        cond_list = list(simplified_hashes.values())
        hash_list = list(simplified_hashes.keys())
        
        # Check RUC
        if self.cache_manager.use_ruc:
            hit, _ = self.cache_manager.ruc.query_subset(hash_list)
            if hit:
                self._logger.info("RUC hit.")
                return False
        
        # Solve
        start = resource.getrusage(resource.RUSAGE_THREAD)
        
        if self.cache_manager.use_ruc:
            _, core, status, solving_time = self.ctx.getModelwithCore(
                cond_list, status=True, timeout=self.solver_timeout
            )
        else:
            _, status, solving_time = self.ctx.getModel_list(
                cond_list, status=True, timeout=self.solver_timeout
            )
            core = None
        
        end = resource.getrusage(resource.RUSAGE_THREAD)
        self.time_tracker.record_solver_time(
            end.ru_utime - start.ru_utime,
            end.ru_stime - start.ru_stime,
            solving_time
        )
        
        if status == SOLVER_STATE.TIMEOUT:
            raise TimeoutError(f"Timeout ({solving_time}ms) for redundancy check")
        elif status == SOLVER_STATE.UNSAT:
            if self.cache_manager.use_ruc and core:
                core_hash = [hash_list[i] for i in core]
                self.cache_manager.ruc.put(core_hash)
        
        sat = status == SOLVER_STATE.SAT
        
        if self.cache_manager.use_redundant_cache:
            h = self.simplify_ast(cond)
            self.cache_manager.redundant_cache.put(h, sat)
        
        return sat
    
    # =========================================================================
    # Path Caching
    # =========================================================================
    
    def check_eq_path(self, cache, path_set, expr_hash) -> bool:
        """Check if path is in equivalence cache."""
        if cache.query_subset(path_set, expr_hash):
            self._logger.info("Eq Path hit. Skip this path.")
            return True
        self._logger.info("Eq Path miss.")
        return False
    
    def check_ineq_path(self, cache, path_set, expr_hash) -> bool:
        """Check if path is in inequivalence cache."""
        if cache.query_superset(path_set, expr_hash):
            self._logger.info("InEq Path hit. Programs inequivalent!")
            return True
        self._logger.info("InEq Path miss.")
        return False
    
    # =========================================================================
    # Model Constraint Generation
    # =========================================================================
    
    def model_to_constraint(self, model: Dict, as_list: bool = False):
        """
        Convert a solver model to constraint AST.
        
        Args:
            model: Solver model dictionary
            as_list: Return as list of constraints
            
        Returns:
            Constraint AST or list of constraints
        """
        constraints = []
        ast = self.ctx.getAstContext()
        
        # Detect default values
        default_mem_val, default_stack_val = 0, 0
        mem_flag, stack_flag = False, False
        reg_size = self.ctx.getGprBitSize()
        
        for _, assign in model.items():
            k = assign.getVariable()
            v = assign.getValue()
            alias = k.getAlias()
            
            if alias.startswith(DEF_MEM_MODEL_PREFIX):
                default_mem_val = v
                mem_flag = True
            elif alias.startswith(DEF_STACK_MODEL_PREFIX):
                default_stack_val = v
                stack_flag = True
            elif alias.startswith(MEM_MODEL_PREFIX):
                mem_flag = True
            elif alias.startswith(STACK_MODEL_PREFIX):
                stack_flag = True
        
        # Create const arrays
        if mem_flag:
            mem_val = ast.constarray(reg_size, default_mem_val, f"memVal{default_mem_val}")
        if self.stack_array and stack_flag:
            stack_val = ast.constarray(reg_size, default_stack_val, f"stackVal{default_stack_val}")
        
        # Build constraints
        for id_, assign in model.items():
            k = assign.getVariable()
            v = assign.getValue()
            
            if k.getType() == SYMBOLIC.REGISTER_VARIABLE:
                reg_name = k.getAlias()
                reg_var = self.ctx.getSymbolicVariable(reg_name)
                reg_ast = ast.variable(reg_var)
                reg_val = ast.bv(v, k.getBitSize())
                constraints.append(ast.equal(reg_ast, reg_val))
                
            elif k.getType() == SYMBOLIC.MEMORY_VARIABLE:
                alias = k.getAlias()
                width = k.getBitSize()
                
                if alias.startswith(MEM_MODEL_PREFIX):
                    addr = k.getOrigin()
                    mem_val = ast.store(mem_val, addr, ast.bv(v, width))
                elif alias.startswith(STACK_MODEL_PREFIX):
                    addr = int(alias.replace(STACK_MODEL_PREFIX, "0x"), 16)
                    stack_val = ast.store(stack_val, addr, ast.bv(v, width))
        
        # Add array constraints
        # Note: After context reset, getSymbolicExpression(0/1) may return registers
        # instead of memory arrays. Check the AST type before using.
        if mem_flag:
            expr0 = self.ctx.getSymbolicExpression(0)
            if expr0 and expr0.getAst().getType() == AST_NODE.ARRAY:
                mem_ast = expr0.getAst()
                constraints.append(ast.equal(mem_ast, mem_val))
        
        if self.stack_array and stack_flag:
            expr1 = self.ctx.getSymbolicExpression(1)
            if expr1 and expr1.getAst().getType() == AST_NODE.ARRAY:
                stack_ast = expr1.getAst()
                constraints.append(ast.equal(stack_ast, stack_val))
        
        if as_list:
            return constraints
        elif len(constraints) == 1:
            return constraints[0]
        else:
            return ast.land(constraints)
    
    def interval_constraint(self, model: Dict) -> List:
        """
        Generate interval constraints for model generalization.
        
        Args:
            model: Solver model
            
        Returns:
            List of interval constraint ASTs
        """
        delta = [0, 1, 2, 3, 4, 5, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
        constraints = []
        ast = self.ctx.getAstContext()
        
        # Similar to model_to_constraint but with interval logic
        default_mem_val, default_stack_val = 0, 0
        mem_flag, stack_flag = False, False
        reg_size = self.ctx.getGprBitSize()
        
        for _, assign in model.items():
            k = assign.getVariable()
            v = assign.getValue()
            alias = k.getAlias()
            
            if alias.startswith(DEF_MEM_MODEL_PREFIX):
                default_mem_val = v
                mem_flag = True
            elif alias.startswith(DEF_STACK_MODEL_PREFIX):
                default_stack_val = v
                stack_flag = True
            elif alias.startswith(MEM_MODEL_PREFIX):
                mem_flag = True
            elif alias.startswith(STACK_MODEL_PREFIX):
                stack_flag = True
        
        if mem_flag:
            mem_val = ast.constarray(reg_size, default_mem_val, f"memVal{default_mem_val}")
        if self.stack_array and stack_flag:
            stack_val = ast.constarray(reg_size, default_stack_val, f"stackVal{default_stack_val}")
        
        for id_, assign in model.items():
            k = assign.getVariable()
            v = assign.getValue()
            
            if k.getType() == SYMBOLIC.REGISTER_VARIABLE:
                reg_name = k.getAlias()
                w = k.getBitSize()
                reg_var = self.ctx.getSymbolicVariable(reg_name)
                reg_ast = ast.variable(reg_var)
                
                # Create interval constraints
                for i in range(1, len(delta)):
                    lst = ast.bv(v + delta[i - 1], w)
                    cur = ast.bv(v + delta[i], w)
                    interval = ast.land([ast.bvugt(reg_ast, lst), ast.bvule(reg_ast, cur)])
                    constraints.append(ast.lnot(interval))
                    
                    lst = ast.bv(v - delta[i - 1], w)
                    cur = ast.bv(v - delta[i], w)
                    interval = ast.land([ast.bvult(reg_ast, lst), ast.bvuge(reg_ast, cur)])
                    constraints.append(ast.lnot(interval))
                
                constraints.append(ast.bvuge(reg_ast, ast.bv(v - delta[-1], w)))
                constraints.append(ast.bvule(reg_ast, ast.bv(v + delta[-1], w)))
                
            elif k.getType() == SYMBOLIC.MEMORY_VARIABLE:
                alias = k.getAlias()
                width = k.getBitSize()
                
                if alias.startswith(MEM_MODEL_PREFIX):
                    addr = k.getOrigin()
                    mem_val = ast.store(mem_val, addr, ast.bv(v, width))
                elif alias.startswith(STACK_MODEL_PREFIX):
                    addr = int(alias.replace(STACK_MODEL_PREFIX, "0x"), 16)
                    stack_val = ast.store(stack_val, addr, ast.bv(v, width))
        
        # Note: After context reset, getSymbolicExpression(0/1) may return registers
        # instead of memory arrays. Check the AST type before using.
        if mem_flag:
            expr0 = self.ctx.getSymbolicExpression(0)
            if expr0 and expr0.getAst().getType() == AST_NODE.ARRAY:
                mem_ast = expr0.getAst()
                constraints.append(ast.equal(mem_ast, mem_val))
        
        if self.stack_array and stack_flag:
            expr1 = self.ctx.getSymbolicExpression(1)
            if expr1 and expr1.getAst().getType() == AST_NODE.ARRAY:
                stack_ast = expr1.getAst()
                constraints.append(ast.equal(stack_ast, stack_val))
        
        return constraints
    
    def interval_generalize(self, interval_constraint: List, formula) -> Any:
        """Generalize model constraint using intervals."""
        ast = self.ctx.getAstContext()
        
        # Handle edge case: if interval_constraint is empty, return True (no constraint)
        if not interval_constraint:
            return ast.bvtrue()
        
        constraint = interval_constraint + [ast.lnot(formula)]
        
        core, status, solving_time = self.ctx.getUnsatCore(
            constraint, status=True, timeout=self.solver_timeout
        )
        
        if status == SOLVER_STATE.TIMEOUT:
            raise TimeoutError(f"Timeout ({solving_time}ms) for generalization")
        elif status == SOLVER_STATE.SAT:
            raise RuntimeError("Model is not a model of formula")
        elif status == SOLVER_STATE.UNSAT:
            new_list = [interval_constraint[i] for i in core if i < len(interval_constraint)]
            # Handle edge case: ast.land requires at least 2 children
            if len(new_list) == 0:
                return ast.bvtrue()
            elif len(new_list) == 1:
                return new_list[0]
            else:
                return ast.land(new_list)
    
    def weaker_model(self, mc, formula) -> Any:
        """Find a weaker model constraint."""
        ast = self.ctx.getAstContext()
        mc_list = self.split_land_node(mc)
        cond = mc_list + [ast.lnot(formula)]
        
        core, status, solving_time = self.ctx.getUnsatCore(
            cond, status=True, timeout=self.solver_timeout
        )
        
        if status == SOLVER_STATE.TIMEOUT:
            raise TimeoutError(f"Timeout ({solving_time}ms) for weaker model")
        elif status == SOLVER_STATE.SAT:
            raise RuntimeError("Model is not a model of formula")
        elif status == SOLVER_STATE.UNSAT:
            new_list = [mc_list[i] for i in core if i < len(mc_list)]
            if not new_list:
                return None
            elif len(new_list) == 1:
                return new_list[0]
            else:
                return ast.land(new_list)
    
    # =========================================================================
    # Main Equivalence Checking
    # =========================================================================
    
    def check_equivalence(
        self,
        result1: List[Tuple],
        result2: List[Tuple],
    ) -> Tuple[bool, Optional[dict]]:
        """
        Check equivalence of two execution results.
        
        Args:
            result1: Symbolic execution results from program 1
            result2: Symbolic execution results from program 2
            
        Returns:
            Tuple of (is_equivalent, counterexample_model or None)
        """
        if not result1:
            self._logger.warning("No execution result for program 1")
        if not result2:
            self._logger.warning("No execution result for program 2")
        
        ast = self.ctx.getAstContext()
        reg_size = self.ctx.getGprBitSize()
        
        # Create dummy variables for caching
        self._dummy_reg = ast.variable(self.ctx.newSymbolicVariable(reg_size, "dummyReg"))
        self._dummy_mem = ast.array(reg_size, 0, "dummyMem")
        
        self._logger.info(f"Path count program 1: {len(result1)}")
        self._logger.info(f"Path count program 2: {len(result2)}")
        
        cm = self.cache_manager
        
        # Compute precondition hash for RPC key (to make cache context-aware)
        pre_cond_hash = frozenset(map(self.simplify_ast, self.pre_cond)) if self.pre_cond else frozenset()
        
        # Initialize path caches on first run
        if self._first_run and (cm.use_epc or cm.use_rpc):
            self._first_run = False
            for idx, path1 in enumerate(result1):
                reg1, mem1, pc1 = path1
                pc_list1 = set(map(self.simplify_ast, self.split_land_node(pc1)))
                # we should not include pre_cond here, because pre_cond is actually 
                # program 2's precond. Program 1's precond is overwritten.
                # Currently we assume that both programs share memory constraints
                # and user-specified preconditions.
                if cm.use_epc:
                    cm.eq_path_reg_cache.put(pc_list1, self.simplify_ast(self._dummy_reg == reg1))
                    cm.eq_path_mem_cache.put(pc_list1, self.simplify_ast(self._dummy_mem == mem1))
                if cm.use_rpc:
                    cm.rpc.put(pc_list1, [idx])
        
        # Check for cached inequivalence
        if cm.use_ipc:
            for res2 in result2:
                reg2, mem2, pc2 = res2
                pc_list2 = pre_cond_hash | set(map(self.simplify_ast, self.split_land_node(pc2)))
                reg2_hash = self.simplify_ast(self._dummy_reg == reg2)
                mem2_hash = self.simplify_ast(self._dummy_mem == mem2)
                
                if self.check_ineq_path(cm.ineq_path_reg_cache, pc_list2, reg2_hash) or \
                   self.check_ineq_path(cm.ineq_path_mem_cache, pc_list2, mem2_hash):
                    return False, None
        
        # Main equivalence checking loop
        for res2 in result2:
            reg2, mem2, pc2 = res2
            
            if cm.use_epc or cm.use_rpc:
                pc_list2 = pre_cond_hash | set(map(self.simplify_ast, self.split_land_node(pc2)))
            
            skip_reg = reg2 is None
            skip_mem = False
            
            if cm.use_epc:
                reg2_hash = self.simplify_ast(self._dummy_reg == reg2) if reg2 else 0
                mem2_hash = self.simplify_ast(self._dummy_mem == mem2)
                skip_reg = skip_reg or self.check_eq_path(cm.eq_path_reg_cache, pc_list2, reg2_hash)
                skip_mem = self.check_eq_path(cm.eq_path_mem_cache, pc_list2, mem2_hash)
                if skip_reg and skip_mem:
                    continue
            
            # Get candidate indices from RPC
            indices = list(range(len(result1)))
            if cm.use_rpc:
                # Include pre_cond_hash in key to make cache context-aware
                rpc_key = pc_list2
                hit, idset = cm.rpc.query_subset(rpc_key)
                if hit:
                    self._logger.info("RPC hit.")
                    indices = idset
            
            compatible_ids = []
            
            for idx in indices:
                reg1, mem1, pc1 = result1[idx]
                
                # Check path compatibility
                path_cond = ast.land(self.pre_cond + [pc2, pc1])
                if not self.check_redundant(path_cond):
                    continue
                compatible_ids.append(idx)
                
                # Check register equivalence
                if not skip_reg:
                    reg_cex_cond = self.pre_cond + [pc2, pc1, reg1 != reg2]    
                    if cm.use_model_reuse:
                        for mc in cm.reg_model_cache.get(idx):
                            sat, model = self._solve([mc] + reg_cex_cond)
                            if sat:
                                self._logger.info(f"Model reuse hit. Path id: {idx}")
                                self._logger.info("RESULT: Register Inequivalence.")
                                cm.reg_model_cache.hitcnt += 1
                                # Return None for model since we only have the constraint, not the original model
                                return False, None
                        cm.reg_model_cache.misscnt += 1
                    
                    sat, model = self._solve(reg_cex_cond)
                    if sat:
                        self._logger.info("RESULT: Register Inequivalence.")
                        if cm.use_model_reuse and model:
                            mc = self.interval_constraint(model)
                            if cm.use_model_generalize:
                                mc = self.interval_generalize(mc, ast.land(reg_cex_cond))
                            cm.reg_model_cache.add(idx, mc)
                        if cm.use_ipc:
                            cm.ineq_path_reg_cache.put(pc_list2, reg2_hash)
                        return False, model
                
                # Check memory equivalence
                if not skip_mem:
                    mem_cex_cond = self.pre_cond + [pc2, pc1, mem1 != mem2]
                    if cm.use_model_reuse:
                        for mc in cm.mem_model_cache.get(idx):
                            sat, model = self._solve([mc] + mem_cex_cond)
                            if sat:
                                self._logger.info(f"Model reuse hit. Path id: {idx}")
                                self._logger.info("RESULT: Memory Inequivalence.")
                                cm.mem_model_cache.hitcnt += 1
                                # Return None for model since we only have the constraint, not the original model
                                return False, None
                        cm.mem_model_cache.misscnt += 1
                    
                    sat, model = self._solve(mem_cex_cond)
                    if sat:
                        self._logger.info("RESULT: Memory Inequivalence.")
                        if cm.use_model_reuse and model:
                            mc = self.interval_constraint(model)
                            if cm.use_model_generalize:
                                mc = self.interval_generalize(mc, ast.land(mem_cex_cond))
                            cm.mem_model_cache.add(idx, mc)
                        if cm.use_ipc:
                            cm.ineq_path_mem_cache.put(pc_list2, mem2_hash)
                        return False, model
            
            # Update caches
            if cm.use_epc:
                cm.eq_path_reg_cache.put(pc_list2, reg2_hash)
                cm.eq_path_mem_cache.put(pc_list2, mem2_hash)
            if cm.use_rpc and len(compatible_ids) < len(indices):
                cm.rpc.put(pc_list2, compatible_ids)
        
        self._logger.info("RESULT: Equivalent.")
        return True, None
