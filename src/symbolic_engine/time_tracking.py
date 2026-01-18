"""
Time tracking component for the symbolic execution engine.

This module provides independent time tracking for different phases:
- Concolic/symbolic execution
- Equivalence checking
- SMT solving
- AST simplification

All time metrics are CPU time using resource.getrusage(resource.RUSAGE_THREAD).
"""

from __future__ import annotations
import resource
import logging
from typing import Optional, List, Callable, TypeVar, Any
from dataclasses import dataclass, field
from contextlib import contextmanager

from .logging_config import get_logging_manager, LoggerNames


T = TypeVar('T')


@dataclass
class TimeMetrics:
    """Container for time metrics (user and system CPU time)."""
    usr: List[float] = field(default_factory=list)
    sys: List[float] = field(default_factory=list)
    
    @property
    def total_usr(self) -> float:
        """Total user CPU time."""
        return sum(self.usr)
    
    @property
    def total_sys(self) -> float:
        """Total system CPU time."""
        return sum(self.sys)
    
    @property
    def total(self) -> float:
        """Total CPU time (user + system)."""
        return self.total_usr + self.total_sys
    
    @property
    def count(self) -> int:
        """Number of recorded samples."""
        return len(self.usr)
    
    def record(self, usr: float, sys: float) -> None:
        """Record a time measurement."""
        self.usr.append(usr)
        self.sys.append(sys)
    
    def clear(self) -> None:
        """Clear all recorded metrics."""
        self.usr.clear()
        self.sys.clear()


class TimeTracker:
    """
    Independent time tracking component for symbolic execution phases.
    
    Tracks CPU time for:
    - Symbolic execution (concolic execution)
    - Equivalence checking
    - SMT solver calls
    - AST simplification
    
    Usage:
        tracker = TimeTracker()
        
        # Using context manager
        with tracker.track_sym_exe():
            # ... symbolic execution code ...
        
        # Or manual tracking
        tracker.start_solver()
        # ... solver code ...
        tracker.stop_solver()
        
        # Get statistics
        tracker.show()
    """
    
    def __init__(self, logger: Optional[logging.Logger] = None):
        """
        Initialize the time tracker.
        
        Args:
            logger: Logger to use for output. If None, uses default.
        """
        self._logger = logger or get_logging_manager().get_time_tracker_logger()
        
        # Time metrics for different phases
        self._sym_exe = TimeMetrics()
        self._eq_check = TimeMetrics()
        self._solver = TimeMetrics()
        self._simplify = TimeMetrics()
        
        # Additional tracking
        self._solver_calls = 0
        self._simplify_calls = 0
        self._solver_triton_times: List[float] = []  # Solver time reported by Triton
        
        # For manual start/stop tracking
        self._start_times: dict = {}
    
    @property
    def sym_exe_time(self) -> TimeMetrics:
        """Get symbolic execution time metrics."""
        return self._sym_exe
    
    @property
    def eq_check_time(self) -> TimeMetrics:
        """Get equivalence checking time metrics."""
        return self._eq_check
    
    @property
    def solver_time(self) -> TimeMetrics:
        """Get solver time metrics."""
        return self._solver
    
    @property
    def simplify_time(self) -> TimeMetrics:
        """Get simplification time metrics."""
        return self._simplify
    
    @property
    def solver_calls(self) -> int:
        """Number of solver calls."""
        return self._solver_calls
    
    @property
    def simplify_calls(self) -> int:
        """Number of simplification calls."""
        return self._simplify_calls
    
    @property
    def solver_triton_total(self) -> float:
        """Total solver time as reported by Triton (in ms)."""
        return sum(self._solver_triton_times)
    
    def clear(self) -> None:
        """Clear all recorded metrics."""
        self._sym_exe.clear()
        self._eq_check.clear()
        self._solver.clear()
        self._simplify.clear()
        self._solver_calls = 0
        self._simplify_calls = 0
        self._solver_triton_times.clear()
        self._start_times.clear()
    
    def _get_cpu_time(self) -> tuple:
        """Get current CPU time (user, system)."""
        usage = resource.getrusage(resource.RUSAGE_THREAD)
        return usage.ru_utime, usage.ru_stime
    
    @contextmanager
    def track_sym_exe(self):
        """Context manager for tracking symbolic execution time."""
        start_usr, start_sys = self._get_cpu_time()
        try:
            yield
        finally:
            end_usr, end_sys = self._get_cpu_time()
            self._sym_exe.record(end_usr - start_usr, end_sys - start_sys)
    
    @contextmanager
    def track_eq_check(self):
        """Context manager for tracking equivalence checking time."""
        start_usr, start_sys = self._get_cpu_time()
        try:
            yield
        finally:
            end_usr, end_sys = self._get_cpu_time()
            self._eq_check.record(end_usr - start_usr, end_sys - start_sys)
    
    @contextmanager
    def track_solver(self):
        """Context manager for tracking solver time."""
        start_usr, start_sys = self._get_cpu_time()
        try:
            yield
        finally:
            end_usr, end_sys = self._get_cpu_time()
            self._solver.record(end_usr - start_usr, end_sys - start_sys)
            self._solver_calls += 1
    
    @contextmanager
    def track_simplify(self):
        """Context manager for tracking simplification time."""
        start_usr, start_sys = self._get_cpu_time()
        try:
            yield
        finally:
            end_usr, end_sys = self._get_cpu_time()
            self._simplify.record(end_usr - start_usr, end_sys - start_sys)
            self._simplify_calls += 1
    
    # Manual start/stop methods for backward compatibility
    
    def start_sym_exe(self) -> None:
        """Start tracking symbolic execution time."""
        self._start_times['sym_exe'] = self._get_cpu_time()
    
    def stop_sym_exe(self) -> None:
        """Stop tracking symbolic execution time."""
        if 'sym_exe' in self._start_times:
            start_usr, start_sys = self._start_times.pop('sym_exe')
            end_usr, end_sys = self._get_cpu_time()
            self._sym_exe.record(end_usr - start_usr, end_sys - start_sys)
    
    def start_eq_check(self) -> None:
        """Start tracking equivalence checking time."""
        self._start_times['eq_check'] = self._get_cpu_time()
    
    def stop_eq_check(self) -> None:
        """Stop tracking equivalence checking time."""
        if 'eq_check' in self._start_times:
            start_usr, start_sys = self._start_times.pop('eq_check')
            end_usr, end_sys = self._get_cpu_time()
            self._eq_check.record(end_usr - start_usr, end_sys - start_sys)
    
    def record_solver_time(self, usr: float, sys: float, triton_time: float = 0) -> None:
        """
        Record solver time directly.
        
        Args:
            usr: User CPU time
            sys: System CPU time
            triton_time: Solver time reported by Triton (ms)
        """
        self._solver.record(usr, sys)
        self._solver_calls += 1
        if triton_time > 0:
            self._solver_triton_times.append(triton_time)
    
    def record_simplify_time(self, usr: float, sys: float) -> None:
        """
        Record simplification time directly.
        
        Args:
            usr: User CPU time
            sys: System CPU time
        """
        self._simplify.record(usr, sys)
        self._simplify_calls += 1
    
    def show(self, logger: Optional[logging.Logger] = None) -> None:
        """
        Display time tracking statistics.
        
        Args:
            logger: Logger to use. If None, uses instance logger.
        """
        log = logger or self._logger
        
        log.info("=" * 40)
        log.info("Time Tracking Summary")
        log.info("=" * 40)
        
        log.info("Symbolic Execution Time:")
        log.info(f"  CPU: {self._sym_exe.total:.4f}s")
        log.info(f"  usr: {self._sym_exe.total_usr:.4f}s")
        log.info(f"  sys: {self._sym_exe.total_sys:.4f}s")
        
        log.info("-" * 40)
        log.info("Equivalence Checking Time:")
        log.info(f"  CPU: {self._eq_check.total:.4f}s")
        log.info(f"  usr: {self._eq_check.total_usr:.4f}s")
        log.info(f"  sys: {self._eq_check.total_sys:.4f}s")
        
        log.info("-" * 40)
        log.info("Solver Time:")
        log.info(f"  Triton reported: {self.solver_triton_total:.2f}ms")
        log.info(f"  CPU: {self._solver.total:.4f}s")
        log.info(f"  usr: {self._solver.total_usr:.4f}s")
        log.info(f"  sys: {self._solver.total_sys:.4f}s")
        log.info(f"  calls: {self._solver_calls}")
        
        log.info("-" * 40)
        log.info("Simplification Time:")
        log.info(f"  CPU: {self._simplify.total:.4f}s")
        log.info(f"  usr: {self._simplify.total_usr:.4f}s")
        log.info(f"  sys: {self._simplify.total_sys:.4f}s")
        log.info(f"  calls: {self._simplify_calls}")
        
        log.info("=" * 40)
    
    def get_summary(self) -> dict:
        """
        Get time tracking summary as a dictionary.
        
        Returns:
            Dictionary with all time metrics.
        """
        return {
            "sym_exe": {
                "total": self._sym_exe.total,
                "usr": self._sym_exe.total_usr,
                "sys": self._sym_exe.total_sys,
            },
            "eq_check": {
                "total": self._eq_check.total,
                "usr": self._eq_check.total_usr,
                "sys": self._eq_check.total_sys,
            },
            "solver": {
                "total": self._solver.total,
                "usr": self._solver.total_usr,
                "sys": self._solver.total_sys,
                "calls": self._solver_calls,
                "triton_total_ms": self.solver_triton_total,
            },
            "simplify": {
                "total": self._simplify.total,
                "usr": self._simplify.total_usr,
                "sys": self._simplify.total_sys,
                "calls": self._simplify_calls,
            },
        }
    
    # Backward compatibility properties (for old interface)
    
    @property
    def symExe_usr(self) -> List[float]:
        """Backward compatibility: symbolic execution user time list."""
        return self._sym_exe.usr
    
    @property
    def symExe_sys(self) -> List[float]:
        """Backward compatibility: symbolic execution system time list."""
        return self._sym_exe.sys
    
    @property
    def eqCheck_usr(self) -> List[float]:
        """Backward compatibility: equivalence checking user time list."""
        return self._eq_check.usr
    
    @property
    def eqCheck_sys(self) -> List[float]:
        """Backward compatibility: equivalence checking system time list."""
        return self._eq_check.sys
    
    @property
    def solver_usr(self) -> List[float]:
        """Backward compatibility: solver user time list."""
        return self._solver.usr
    
    @property
    def solver_sys(self) -> List[float]:
        """Backward compatibility: solver system time list."""
        return self._solver.sys
    
    @property
    def simp_usr(self) -> List[float]:
        """Backward compatibility: simplification user time list."""
        return self._simplify.usr
    
    @property
    def simp_sys(self) -> List[float]:
        """Backward compatibility: simplification system time list."""
        return self._simplify.sys
    
    @property
    def simp_calls(self) -> int:
        """Backward compatibility: simplification call count."""
        return self._simplify_calls
    
    @simp_calls.setter
    def simp_calls(self, value: int) -> None:
        """Backward compatibility: set simplification call count."""
        self._simplify_calls = value
    
    @property
    def solver_by_triton(self) -> List[float]:
        """Backward compatibility: solver times reported by Triton."""
        return self._solver_triton_times
