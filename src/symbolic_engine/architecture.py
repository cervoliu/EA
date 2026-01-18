"""
Architecture abstraction for supporting multiple CPU architectures.

This module provides an architecture-agnostic interface for the symbolic
execution engine to support both x86_64 and AArch64 (and potentially others).
"""

from enum import Enum, auto
from typing import Optional, Set
from dataclasses import dataclass
from triton import ARCH, CPUSIZE


class Architecture(Enum):
    """Supported CPU architectures."""
    X86_64 = auto()
    AARCH64 = auto()


@dataclass(frozen=True)
class ArchConfig:
    """Configuration for a specific architecture."""
    triton_arch: int  # Triton ARCH constant
    default_ret_reg: str  # Default return register name
    stack_pointer_name: str  # Name of stack pointer register
    instruction_pointer_name: str  # Name of instruction pointer register
    blocked_regs: Set[str]  # Registers not to symbolize
    max_instruction_size: int  # Maximum instruction byte size
    default_arg_reg: str  # Default first argument register
    default_arg_value: int  # Default argument initial value
    
    @property
    def gpr_size(self) -> int:
        """Return general purpose register size in bytes."""
        return 8  # 64-bit for both x86_64 and AArch64


# Architecture configurations
ARCH_CONFIGS = {
    Architecture.X86_64: ArchConfig(
        triton_arch=ARCH.X86_64,
        default_ret_reg="rax",
        stack_pointer_name="rsp",
        instruction_pointer_name="rip",
        blocked_regs={"rsp"},
        max_instruction_size=15,
        default_arg_reg="rdi",
        default_arg_value=0x0,
    ),
    Architecture.AARCH64: ArchConfig(
        triton_arch=ARCH.AARCH64,
        default_ret_reg="x0",
        stack_pointer_name="sp",
        instruction_pointer_name="pc",
        blocked_regs={"wsp"},
        max_instruction_size=4,
        default_arg_reg="x0",
        default_arg_value=0x50000,
    ),
}


def get_arch_config(arch: Architecture) -> ArchConfig:
    """Get the configuration for a specific architecture."""
    if arch not in ARCH_CONFIGS:
        raise ValueError(f"Unsupported architecture: {arch}")
    return ARCH_CONFIGS[arch]


def parse_architecture(arch_str: str) -> Architecture:
    """
    Parse architecture string to Architecture enum.
    
    Args:
        arch_str: Architecture string ('x86_64', 'x86-64', 'amd64', 'aarch64', 'arm64')
        
    Returns:
        Architecture enum value
        
    Raises:
        ValueError: If architecture string is not recognized
    """
    arch_lower = arch_str.lower().replace("-", "_").replace(" ", "_")
    
    x86_names = {"x86_64", "x86", "amd64", "x64", "intel64"}
    aarch64_names = {"aarch64", "arm64", "armv8", "arm"}
    
    if arch_lower in x86_names:
        return Architecture.X86_64
    elif arch_lower in aarch64_names:
        return Architecture.AARCH64
    else:
        raise ValueError(f"Unknown architecture: {arch_str}")
