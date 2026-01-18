"""
Logging component for the symbolic execution engine.

This module provides a centralized logging system with different loggers
for different components (symbolic engine, equivalence checker, cache, etc.).
"""

import logging
import sys
from typing import Optional, Dict
from enum import Enum, auto


class LogLevel(Enum):
    """Log levels enum for convenient configuration."""
    DEBUG = logging.DEBUG
    INFO = logging.INFO
    WARNING = logging.WARNING
    ERROR = logging.ERROR
    CRITICAL = logging.CRITICAL


class LoggerNames:
    """Standardized logger names for different components."""
    ROOT = "EA"
    SYMBOLIC_ENGINE = "EA.SymbolicEngine"
    EQUIVALENCE_CHECKER = "EA.EquivalenceChecker"
    CACHE = "EA.Cache"
    TIME_TRACKER = "EA.TimeTracker"
    PROGRAM_LOADER = "EA.ProgramLoader"
    EXECUTOR = "EA.Executor"


class LoggingManager:
    """
    Centralized logging manager for the EA symbolic execution engine.
    
    This class manages loggers for different components and provides
    convenient methods for configuration.
    """
    
    _instance: Optional['LoggingManager'] = None
    _initialized: bool = False
    
    def __new__(cls):
        """Singleton pattern to ensure single logging configuration."""
        if cls._instance is None:
            cls._instance = super().__new__(cls)
        return cls._instance
    
    def __init__(self):
        if LoggingManager._initialized:
            return
            
        self._loggers: Dict[str, logging.Logger] = {}
        self._default_level = logging.INFO
        self._default_format = "%(asctime)s - %(name)s - %(levelname)s - %(message)s"
        self._simple_format = "%(name)s - %(levelname)s - %(message)s"
        self._handler: Optional[logging.Handler] = None
        
        LoggingManager._initialized = True
    
    def setup(
        self,
        level: int = logging.INFO,
        format_str: Optional[str] = None,
        stream: Optional[object] = None,
        filename: Optional[str] = None,
    ) -> None:
        """
        Setup the logging system with specified configuration.
        
        Args:
            level: Default log level for all loggers
            format_str: Log message format string
            stream: Output stream (default: sys.stderr)
            filename: If specified, log to this file instead of stream
        """
        self._default_level = level
        
        if format_str is None:
            format_str = self._simple_format
            
        formatter = logging.Formatter(format_str)
        
        # Remove existing handler if present
        root_logger = logging.getLogger(LoggerNames.ROOT)
        if self._handler:
            root_logger.removeHandler(self._handler)
        
        # Create new handler
        if filename:
            self._handler = logging.FileHandler(filename)
        else:
            self._handler = logging.StreamHandler(stream or sys.stderr)
        
        self._handler.setFormatter(formatter)
        root_logger.addHandler(self._handler)
        root_logger.setLevel(level)
        
        # Update all existing loggers
        for logger in self._loggers.values():
            logger.setLevel(level)
    
    def get_logger(self, name: str, level: Optional[int] = None) -> logging.Logger:
        """
        Get or create a logger with the specified name.
        
        Args:
            name: Logger name (should use LoggerNames constants)
            level: Optional specific level for this logger
            
        Returns:
            Configured logger instance
        """
        if name not in self._loggers:
            logger = logging.getLogger(name)
            logger.setLevel(level or self._default_level)
            self._loggers[name] = logger
        elif level is not None:
            self._loggers[name].setLevel(level)
            
        return self._loggers[name]
    
    def get_engine_logger(self, identifier: str = "") -> logging.Logger:
        """Get logger for the symbolic engine component."""
        name = f"{LoggerNames.SYMBOLIC_ENGINE}.{identifier}" if identifier else LoggerNames.SYMBOLIC_ENGINE
        return self.get_logger(name)
    
    def get_checker_logger(self, identifier: str = "") -> logging.Logger:
        """Get logger for the equivalence checker component."""
        name = f"{LoggerNames.EQUIVALENCE_CHECKER}.{identifier}" if identifier else LoggerNames.EQUIVALENCE_CHECKER
        return self.get_logger(name)
    
    def get_cache_logger(self) -> logging.Logger:
        """Get logger for cache operations."""
        return self.get_logger(LoggerNames.CACHE)
    
    def get_time_tracker_logger(self) -> logging.Logger:
        """Get logger for time tracking."""
        return self.get_logger(LoggerNames.TIME_TRACKER)
    
    def get_loader_logger(self) -> logging.Logger:
        """Get logger for program loading."""
        return self.get_logger(LoggerNames.PROGRAM_LOADER)
    
    def get_executor_logger(self) -> logging.Logger:
        """Get logger for symbolic execution."""
        return self.get_logger(LoggerNames.EXECUTOR)
    
    def set_level(self, name: str, level: int) -> None:
        """Set log level for a specific logger."""
        if name in self._loggers:
            self._loggers[name].setLevel(level)
    
    def set_all_levels(self, level: int) -> None:
        """Set log level for all loggers."""
        self._default_level = level
        for logger in self._loggers.values():
            logger.setLevel(level)
        logging.getLogger(LoggerNames.ROOT).setLevel(level)
    
    def enable_debug(self) -> None:
        """Enable debug logging for all components."""
        self.set_all_levels(logging.DEBUG)
    
    def enable_quiet(self) -> None:
        """Set all loggers to WARNING level (quiet mode)."""
        self.set_all_levels(logging.WARNING)


# Global singleton instance
_logging_manager: Optional[LoggingManager] = None


def get_logging_manager() -> LoggingManager:
    """Get the global logging manager instance."""
    global _logging_manager
    if _logging_manager is None:
        _logging_manager = LoggingManager()
    return _logging_manager


def get_logger(name: str) -> logging.Logger:
    """Convenience function to get a logger."""
    return get_logging_manager().get_logger(name)


def setup_logging(
    level: int = logging.INFO,
    format_str: Optional[str] = None,
    stream: Optional[object] = None,
    filename: Optional[str] = None,
) -> None:
    """Convenience function to setup logging."""
    get_logging_manager().setup(level, format_str, stream, filename)
