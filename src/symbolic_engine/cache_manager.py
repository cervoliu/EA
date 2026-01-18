"""
Cache management component for equivalence checking optimizations.

This module provides a unified cache manager that handles all caching
optimizations used during equivalence checking:
- Trivial cache: Caches results of solved constraints
- Redundant cache: Caches path condition satisfiability
- Unsat core cache: Caches unsat cores for faster pruning
- Path caches (EPC/IPC): Caches equivalent/inequivalent path results
- Model cache: Caches models for reuse
- RPC/RUC: Redundant path/unsat core caching
"""

from __future__ import annotations
import logging
from typing import Optional, Any, Tuple, Set, Dict, List
from dataclasses import dataclass, field

from .logging_config import get_logging_manager, LoggerNames


@dataclass
class CacheStats:
    """Statistics for a single cache."""
    size: int = 0
    hits: int = 0
    misses: int = 0
    
    @property
    def hit_rate(self) -> float:
        """Calculate hit rate."""
        total = self.hits + self.misses
        return self.hits / total if total > 0 else 0.0
    
    def record_hit(self) -> None:
        """Record a cache hit."""
        self.hits += 1
    
    def record_miss(self) -> None:
        """Record a cache miss."""
        self.misses += 1
    
    def update_size(self, size: int) -> None:
        """Update cache size."""
        self.size = size


class CacheManager:
    """
    Unified cache manager for equivalence checking optimizations.
    
    This class manages all caching mechanisms used during equivalence checking
    and provides a clean interface for enabling/disabling and accessing caches.
    
    Supported caches:
    - trivial_cache: Caches constraint solving results
    - redundant_cache: Caches path condition satisfiability
    - unsat_core_cache: Caches unsat cores
    - eq_path_reg_cache: Caches equivalent paths (register)
    - eq_path_mem_cache: Caches equivalent paths (memory)
    - ineq_path_reg_cache: Caches inequivalent paths (register)
    - ineq_path_mem_cache: Caches inequivalent paths (memory)
    - reg_model_cache: Caches register models for reuse
    - mem_model_cache: Caches memory models for reuse
    - rpc: Redundant path cache
    - ruc: Redundant unsat core cache
    """
    
    def __init__(
        self,
        logger: Optional[logging.Logger] = None,
        # Enable flags
        use_trivial_cache: bool = False,
        use_redundant_cache: bool = False,
        use_unsat_core_cache: bool = False,
        use_epc: bool = False,  # Equivalent path cache
        use_ipc: bool = False,  # Inequivalent path cache
        use_rpc: bool = False,  # Redundant path cache
        use_ruc: bool = False,  # Redundant unsat core cache
        use_model_reuse: bool = False,
        use_model_generalize: bool = False,
    ):
        """
        Initialize the cache manager.
        
        Args:
            logger: Logger instance
            use_trivial_cache: Enable trivial result caching
            use_redundant_cache: Enable redundant constraint caching
            use_unsat_core_cache: Enable unsat core caching
            use_epc: Enable equivalent path caching
            use_ipc: Enable inequivalent path caching
            use_rpc: Enable redundant path caching
            use_ruc: Enable redundant unsat core caching
            use_model_reuse: Enable model reuse optimization
            use_model_generalize: Enable model generalization
        """
        self._logger = logger or get_logging_manager().get_cache_logger()
        
        # Enable flags
        self.use_trivial_cache = use_trivial_cache
        self.use_redundant_cache = use_redundant_cache
        self.use_unsat_core_cache = use_unsat_core_cache
        self.use_epc = use_epc
        self.use_ipc = use_ipc
        self.use_rpc = use_rpc
        self.use_ruc = use_ruc
        self.use_model_reuse = use_model_reuse
        self.use_model_generalize = use_model_generalize
        
        # Cache instances (lazy initialized)
        self._trivial_cache = None
        self._redundant_cache = None
        self._unsat_core_cache = None
        self._eq_path_reg_cache = None
        self._eq_path_mem_cache = None
        self._ineq_path_reg_cache = None
        self._ineq_path_mem_cache = None
        self._reg_model_cache = None
        self._mem_model_cache = None
        self._rpc = None
        self._ruc = None
        
        # Stats tracking
        self._stats: Dict[str, CacheStats] = {}
    
    def _lazy_import_caches(self):
        """Lazily import cache classes to avoid circular imports."""
        # Import the cache implementations
        try:
            from smtCache import SmtCache
            from setCache import SetCache
            from pathCache import PathCache
            from modelCache import ModelCache
        except ImportError:
            import sys
            import os
            _base_dir = os.path.dirname(os.path.abspath(__file__))
            sys.path.insert(0, os.path.join(_base_dir, '..', 'cache'))
            from smtCache import SmtCache
            from setCache import SetCache
            from pathCache import PathCache
            from modelCache import ModelCache
        
        return SmtCache, SetCache, PathCache, ModelCache
    
    def _ensure_caches_initialized(self):
        """Initialize cache instances if not already done."""
        if self._trivial_cache is not None:
            return
        
        SmtCache, SetCache, PathCache, ModelCache = self._lazy_import_caches()
        
        self._trivial_cache = SmtCache()
        self._redundant_cache = SmtCache()
        self._unsat_core_cache = SetCache()
        self._eq_path_reg_cache = PathCache()
        self._eq_path_mem_cache = PathCache()
        self._ineq_path_reg_cache = PathCache()
        self._ineq_path_mem_cache = PathCache()
        self._reg_model_cache = ModelCache()
        self._mem_model_cache = ModelCache()
        self._rpc = SetCache()
        self._ruc = SetCache()
    
    # Properties to access caches with lazy initialization
    
    @property
    def trivial_cache(self):
        """Get trivial cache (SmtCache)."""
        self._ensure_caches_initialized()
        return self._trivial_cache
    
    @property
    def redundant_cache(self):
        """Get redundant cache (SmtCache)."""
        self._ensure_caches_initialized()
        return self._redundant_cache
    
    @property
    def unsat_core_cache(self):
        """Get unsat core cache (SetCache)."""
        self._ensure_caches_initialized()
        return self._unsat_core_cache
    
    @property
    def eq_path_reg_cache(self):
        """Get equivalent path register cache (PathCache)."""
        self._ensure_caches_initialized()
        return self._eq_path_reg_cache
    
    @property
    def eq_path_mem_cache(self):
        """Get equivalent path memory cache (PathCache)."""
        self._ensure_caches_initialized()
        return self._eq_path_mem_cache
    
    @property
    def ineq_path_reg_cache(self):
        """Get inequivalent path register cache (PathCache)."""
        self._ensure_caches_initialized()
        return self._ineq_path_reg_cache
    
    @property
    def ineq_path_mem_cache(self):
        """Get inequivalent path memory cache (PathCache)."""
        self._ensure_caches_initialized()
        return self._ineq_path_mem_cache
    
    @property
    def reg_model_cache(self):
        """Get register model cache (ModelCache)."""
        self._ensure_caches_initialized()
        return self._reg_model_cache
    
    @property
    def mem_model_cache(self):
        """Get memory model cache (ModelCache)."""
        self._ensure_caches_initialized()
        return self._mem_model_cache
    
    @property
    def rpc(self):
        """Get redundant path cache (SetCache)."""
        self._ensure_caches_initialized()
        return self._rpc
    
    @property
    def ruc(self):
        """Get redundant unsat core cache (SetCache)."""
        self._ensure_caches_initialized()
        return self._ruc
    
    # Enable/disable methods
    
    def enable_trivial_cache(self) -> None:
        """Enable trivial cache."""
        self._logger.info("Enable trivial cache.")
        self.use_trivial_cache = True
    
    def disable_trivial_cache(self) -> None:
        """Disable trivial cache."""
        self._logger.info("Disable trivial cache.")
        self.use_trivial_cache = False
    
    def enable_redundant_cache(self) -> None:
        """Enable redundant cache."""
        self._logger.info("Enable redundant cache.")
        self.use_redundant_cache = True
    
    def disable_redundant_cache(self) -> None:
        """Disable redundant cache."""
        self._logger.info("Disable redundant cache.")
        self.use_redundant_cache = False
    
    def enable_unsat_core_cache(self) -> None:
        """Enable unsat core cache."""
        self._logger.info("Enable unsat core cache.")
        self.use_unsat_core_cache = True
    
    def disable_unsat_core_cache(self) -> None:
        """Disable unsat core cache."""
        self._logger.info("Disable unsat core cache.")
        self.use_unsat_core_cache = False
    
    def enable_epc(self) -> None:
        """Enable equivalent path cache."""
        self._logger.info("Enable equivalent path cache.")
        self.use_epc = True
    
    def disable_epc(self) -> None:
        """Disable equivalent path cache."""
        self._logger.info("Disable equivalent path cache.")
        self.use_epc = False
    
    def enable_ipc(self) -> None:
        """Enable inequivalent path cache."""
        self._logger.info("Enable inequivalent path cache.")
        self.use_ipc = True
    
    def disable_ipc(self) -> None:
        """Disable inequivalent path cache."""
        self._logger.info("Disable inequivalent path cache.")
        self.use_ipc = False
    
    def enable_rpc(self) -> None:
        """Enable redundant path cache."""
        self._logger.info("Enable RPC.")
        self.use_rpc = True
    
    def disable_rpc(self) -> None:
        """Disable redundant path cache."""
        self._logger.info("Disable RPC.")
        self.use_rpc = False
    
    def enable_ruc(self) -> None:
        """Enable redundant unsat core cache."""
        self._logger.info("Enable RUC.")
        self.use_ruc = True
    
    def disable_ruc(self) -> None:
        """Disable redundant unsat core cache."""
        self._logger.info("Disable RUC.")
        self.use_ruc = False
    
    def enable_model_reuse(self) -> None:
        """Enable model reuse optimization."""
        self._logger.info("Enable model reuse.")
        self.use_model_reuse = True
    
    def disable_model_reuse(self) -> None:
        """Disable model reuse optimization."""
        self._logger.info("Disable model reuse.")
        self.use_model_reuse = False
    
    def enable_model_generalize(self) -> None:
        """Enable model generalization."""
        self._logger.info("Enable model generalize.")
        self.use_model_generalize = True
    
    def disable_model_generalize(self) -> None:
        """Disable model generalization."""
        self._logger.info("Disable model generalize.")
        self.use_model_generalize = False
    
    # Statistics and logging
    
    def log_statistics(self, logger: Optional[logging.Logger] = None) -> None:
        """
        Log cache statistics.
        
        Args:
            logger: Logger to use. If None, uses instance logger.
        """
        log = logger or self._logger
        
        self._ensure_caches_initialized()
        
        if self.use_trivial_cache:
            log.info(f"Trivial cache size: {self._trivial_cache.size()}")
            log.info(f"Trivial cache hit: {self._trivial_cache.hitcnt}")
            log.info(f"Trivial cache miss: {self._trivial_cache.misscnt}")
        
        if self.use_redundant_cache:
            log.info(f"Redundant cache size: {self._redundant_cache.size()}")
            log.info(f"Redundant cache hit: {self._redundant_cache.hitcnt}")
            log.info(f"Redundant cache miss: {self._redundant_cache.misscnt}")
        
        if self.use_unsat_core_cache:
            log.info(f"Unsat core cache size: {self._unsat_core_cache.size()}")
            log.info(f"Unsat core cache hit: {self._unsat_core_cache.hitcnt}")
            log.info(f"Unsat core cache miss: {self._unsat_core_cache.misscnt}")
        
        if self.use_epc:
            log.info(f"Eq Path Reg cache size: {self._eq_path_reg_cache.size()}")
            log.info(f"Eq Path Reg cache hit: {self._eq_path_reg_cache.hitcnt}")
            log.info(f"Eq Path Reg cache miss: {self._eq_path_reg_cache.misscnt}")
            log.info(f"Eq Path Mem cache size: {self._eq_path_mem_cache.size()}")
            log.info(f"Eq Path Mem cache hit: {self._eq_path_mem_cache.hitcnt}")
            log.info(f"Eq Path Mem cache miss: {self._eq_path_mem_cache.misscnt}")
        
        if self.use_ipc:
            log.info(f"InEq Path Reg cache size: {self._ineq_path_reg_cache.size()}")
            log.info(f"InEq Path Reg cache hit: {self._ineq_path_reg_cache.hitcnt}")
            log.info(f"InEq Path Reg cache miss: {self._ineq_path_reg_cache.misscnt}")
            log.info(f"InEq Path Mem cache size: {self._ineq_path_mem_cache.size()}")
            log.info(f"InEq Path Mem cache hit: {self._ineq_path_mem_cache.hitcnt}")
            log.info(f"InEq Path Mem cache miss: {self._ineq_path_mem_cache.misscnt}")
        
        if self.use_ruc:
            log.info(f"RUC cache size: {self._ruc.size()}")
            log.info(f"RUC cache hit: {self._ruc.hitcnt}")
            log.info(f"RUC cache miss: {self._ruc.misscnt}")
        
        if self.use_rpc:
            log.info(f"RPC cache size: {self._rpc.size()}")
            log.info(f"RPC cache hit: {self._rpc.hitcnt}")
            log.info(f"RPC cache miss: {self._rpc.misscnt}")
        
        if self.use_model_reuse:
            log.info(f"Reg Model reuse cache size: {self._reg_model_cache.size()}")
            log.info(f"Reg Model reuse cache hit: {self._reg_model_cache.hitcnt}")
            log.info(f"Reg Model reuse cache miss: {self._reg_model_cache.misscnt}")
            log.info(f"Mem Model reuse cache size: {self._mem_model_cache.size()}")
            log.info(f"Mem Model reuse cache hit: {self._mem_model_cache.hitcnt}")
            log.info(f"Mem Model reuse cache miss: {self._mem_model_cache.misscnt}")
    
    def get_statistics(self) -> Dict[str, Dict[str, int]]:
        """
        Get cache statistics as a dictionary.
        
        Returns:
            Dictionary with cache statistics.
        """
        self._ensure_caches_initialized()
        
        stats = {}
        
        if self.use_trivial_cache:
            stats['trivial_cache'] = {
                'size': self._trivial_cache.size(),
                'hits': self._trivial_cache.hitcnt,
                'misses': self._trivial_cache.misscnt,
            }
        
        if self.use_redundant_cache:
            stats['redundant_cache'] = {
                'size': self._redundant_cache.size(),
                'hits': self._redundant_cache.hitcnt,
                'misses': self._redundant_cache.misscnt,
            }
        
        # Add other caches as needed...
        
        return stats
    
    def clear_all(self) -> None:
        """Clear all caches."""
        # The cache implementations should have clear methods
        # This is a placeholder for when that's needed
        self._logger.info("Clearing all caches...")
