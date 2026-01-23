"""
Sandbox module for counterexample emulation and difference analysis.

This module provides functionality to:
1. Emulate programs with counterexample inputs using Triton
2. Compare output states between two programs
3. Report differences to explain why inequivalence was detected
"""

import os
import json
import logging
from dataclasses import dataclass, field
from typing import Dict, List, Tuple, Optional, Set, Any, Union
from triton import (
    TritonContext, Instruction, MemoryAccess,
    ARCH, CPUSIZE, OPCODE, MODE
)

try:
    import lief
except ImportError:
    lief = None

from preProcess.basicConfig import (
    MEM_MODEL_PREFIX, STACK_MODEL_PREFIX,
    DEF_MEM_MODEL_PREFIX, DEF_STACK_MODEL_PREFIX,
    REG_PREFFIX, DEF_TEXT_ADDR
)
from preProcess.asm2byte import asmFile2Byte, asmStr2Byte

from .architecture import Architecture, get_arch_config


@dataclass
class ExecutionState:
    """Captured state after program execution."""
    # Register values: name -> value
    registers: Dict[str, int] = field(default_factory=dict)
    # Memory values: address -> byte value
    memory: Dict[int, int] = field(default_factory=dict)
    # Written memory addresses during execution
    written_addrs: Set[int] = field(default_factory=set)
    # Read memory addresses during execution
    read_addrs: Set[int] = field(default_factory=set)
    # Instructions executed
    instructions: List[str] = field(default_factory=list)
    # Final PC
    final_pc: int = 0
    # Return value (if applicable)
    return_value: Optional[int] = None
    # Execution error (if any)
    error: Optional[str] = None


@dataclass
class StateDiff:
    """Differences between two execution states."""
    # Register differences: name -> (value1, value2)
    register_diffs: Dict[str, Tuple[int, int]] = field(default_factory=dict)
    # Memory differences: address -> (value1, value2)
    memory_diffs: Dict[int, Tuple[int, int]] = field(default_factory=dict)
    # Registers only in state1
    registers_only_in_1: Dict[str, int] = field(default_factory=dict)
    # Registers only in state2
    registers_only_in_2: Dict[str, int] = field(default_factory=dict)
    # Memory only in state1
    memory_only_in_1: Dict[int, int] = field(default_factory=dict)
    # Memory only in state2
    memory_only_in_2: Dict[int, int] = field(default_factory=dict)
    # Return value difference
    return_diff: Optional[Tuple[Optional[int], Optional[int]]] = None
    
    def has_differences(self) -> bool:
        """Check if there are any differences."""
        return bool(
            self.register_diffs or
            self.memory_diffs or
            self.registers_only_in_1 or
            self.registers_only_in_2 or
            self.memory_only_in_1 or
            self.memory_only_in_2 or
            self.return_diff
        )


class Sandbox:
    """
    Sandbox for concrete execution and difference analysis.
    
    Uses Triton for concrete emulation of programs with counterexample inputs.
    Supports both assembly files and ELF binaries with rodata sections.
    """
    
    def __init__(
        self,
        arch: Architecture = Architecture.AARCH64,
        text_addr: int = DEF_TEXT_ADDR,
        max_instructions: int = 10000,
        logger: Optional[logging.Logger] = None
    ):
        """
        Initialize sandbox.
        
        Args:
            arch: Target architecture
            text_addr: Base address for .text section
            max_instructions: Maximum instructions to execute (safety limit)
            logger: Optional logger instance
        """
        self.arch = arch
        self.arch_config = get_arch_config(arch)
        self.text_addr = text_addr
        self.entry_addr = text_addr
        self.max_instructions = max_instructions
        self._logger = logger or logging.getLogger(__name__)
        
        # Triton context
        self.ctx = TritonContext(self.arch_config.triton_arch)
        
        # Rodata storage for ELF files
        self._rodata: Dict[int, int] = {}
        
        # Tracked memory operations
        self._write_mem: Set[int] = set()
        self._read_mem: Set[int] = set()
        
        # Byte cache for assembly files
        self._byte_cache: Dict[str, Tuple[bytes, int]] = {}
    
    def _write_mem_callback(self, ctx: TritonContext, mem_access: MemoryAccess, value):
        """Callback to track memory writes."""
        addr = mem_access.getAddress()
        size = mem_access.getSize()
        for i in range(size):
            self._write_mem.add(addr + i)
    
    def _read_mem_callback(self, ctx: TritonContext, mem_access: MemoryAccess):
        """Callback to track memory reads."""
        addr = mem_access.getAddress()
        size = mem_access.getSize()
        for i in range(size):
            self._read_mem.add(addr + i)
    
    def reset(self) -> None:
        """Reset the context for a new execution."""
        self.ctx.reset()
        self._write_mem.clear()
        self._read_mem.clear()
        
        # Re-add callbacks after reset
        from triton import CALLBACK
        self.ctx.addCallback(CALLBACK.SET_CONCRETE_MEMORY_VALUE, self._write_mem_callback)
        self.ctx.addCallback(CALLBACK.GET_CONCRETE_MEMORY_VALUE, self._read_mem_callback)
        
    @property
    def _pc_register(self):
        """Get the program counter register for the current architecture."""
        if self.arch == Architecture.X86_64:
            return self.ctx.registers.rip
        else:  # AArch64
            return self.ctx.registers.pc
    
    def _load_asm_file(self, path: str) -> Tuple[bytes, int]:
        """Load assembly file and convert to machine code."""
        if path not in self._byte_cache:
            byte_str, entry = asmFile2Byte(path=path, method="cross", text=self.text_addr)
            if byte_str:
                program_bytes = bytes.fromhex(byte_str)
                # Add return instruction
                if self.arch == Architecture.X86_64:
                    ret_bytes = bytes([0xc3])  # RET for x86_64
                else:
                    ret_bytes = bytes([0xc0, 0x03, 0x5f, 0xd6])  # RET for AArch64
                program_bytes += ret_bytes
                self._byte_cache[path] = (program_bytes, entry)
            else:
                raise RuntimeError(f"Failed to convert assembly file: {path}")
        return self._byte_cache[path]
    
    def _load_elf_file(self, path: str) -> Tuple[bytes, int, Dict[int, int]]:
        """
        Load ELF file and extract text section and rodata.
        
        Returns:
            Tuple of (program_bytes, entry_addr, rodata_dict)
        """
        if lief is None:
            raise RuntimeError("lief library required for ELF parsing")
        
        try:
            binary = lief.parse(path)
        except Exception as e:
            raise RuntimeError(f"Failed to parse ELF: {path}: {e}") from e
        
        if binary is None:
            raise RuntimeError(f"Failed to parse binary: {path}")
        
        entry_addr = binary.entrypoint
        
        # Load text sections
        text_sections = [
            s for s in binary.sections
            if s.name and s.name.startswith('.text') and s.size > 0
        ]
        text_sections.sort(key=lambda s: s.virtual_address)
        
        if not text_sections:
            raise RuntimeError(f"No .text section found in {path}")
        
        start_vma = text_sections[0].virtual_address
        end_vma = max(s.virtual_address + s.size for s in text_sections)
        total_size = end_vma - start_vma
        
        assembled = bytearray(total_size)
        for sec in text_sections:
            offset = sec.virtual_address - start_vma
            content = bytes(sec.content)
            assembled[offset:offset + len(content)] = content
        
        # Extract rodata
        rodata = {}
        for sec in binary.sections:
            if sec.name and sec.name.startswith('.rodata') and sec.size > 0:
                vma = sec.virtual_address
                content = bytes(sec.content)
                for i, byte_val in enumerate(content):
                    rodata[vma + i] = byte_val
        
        return bytes(assembled), start_vma, rodata
    
    def load_program(self, path: str, entry_func: Optional[str] = None) -> None:
        """
        Load program into context memory.
        
        Args:
            path: Path to program (assembly file or ELF)
            entry_func: Optional entry function name (for ELF files)
        """
        self._rodata.clear()
        
        if path.endswith('.s'):
            # Assembly file
            program_bytes, self.entry_addr = self._load_asm_file(path)
            self.ctx.EA_setOnlyConcreteMemoryAreaValue(self.entry_addr, program_bytes, False)
        else:
            # ELF file
            program_bytes, text_start, rodata = self._load_elf_file(path)
            self.entry_addr = text_start
            self._rodata = rodata
            
            # Load text section
            self.ctx.EA_setOnlyConcreteMemoryAreaValue(text_start, program_bytes, False)
            
            # Load rodata
            for addr, byte_val in rodata.items():
                self.ctx.setConcreteMemoryValue(addr, byte_val)
            
            # If entry function specified, find it
            if entry_func and lief:
                binary = lief.parse(path)
                if binary:
                    symbol = binary.get_symbol(entry_func)
                    if symbol and symbol.value != 0:
                        self.entry_addr = symbol.value
    
    def seed_context(self, cex: Dict[str, Any]) -> None:
        """
        Initialize context with counterexample values.
        
        Handles two formats:
        1. String keys with prefixes (from postprocessed counterexample):
            - "reg#<name>": register value
            - "memory#x<hex>": memory byte value
            - "stack#x<hex>": stack byte value
            - "defMem": default memory value
            - "defStack": default stack value
        
        2. Direct Triton Register objects as keys (from _regular_model):
            - Register object: register value
        
        Args:
            cex: Counterexample dictionary
        """
        # Get default values (works with string keys)
        default_mem = cex.get(DEF_MEM_MODEL_PREFIX, 0x00)
        default_stack = cex.get(DEF_STACK_MODEL_PREFIX, 0x00)
        
        # Set default memory value
        self.ctx.EA_setDefaultMemoryValue(default_mem)
        
        # Process all keys
        for key, value in cex.items():
            # Get integer value from value (might be SolverModel or int)
            if hasattr(value, 'getValue'):
                int_value = value.getValue()
            elif isinstance(value, int):
                int_value = value
            else:
                continue
            
            # Handle different key types
            if isinstance(key, str):
                # String key format
                if key.startswith(REG_PREFFIX):
                    reg_name = key[len(REG_PREFFIX):]
                    try:
                        reg = self.ctx.getRegister(reg_name)
                        self.ctx.setConcreteRegisterValue(reg, int_value)
                        self._logger.debug(f"Set register {reg_name} = {hex(int_value)}")
                    except Exception as e:
                        self._logger.debug(f"Could not set register {reg_name}: {e}")
                        
                elif key.startswith(MEM_MODEL_PREFIX):
                    addr_str = key[len(MEM_MODEL_PREFIX):]
                    addr = int(addr_str, 16)
                    self.ctx.setConcreteMemoryValue(addr, int_value & 0xFF)
                    self._logger.debug(f"Set memory [{hex(addr)}] = {hex(int_value)}")
                    
                elif key.startswith(STACK_MODEL_PREFIX):
                    addr_str = key[len(STACK_MODEL_PREFIX):]
                    addr = int(addr_str, 16)
                    self.ctx.setConcreteMemoryValue(addr, int_value & 0xFF)
                    self._logger.debug(f"Set stack [{hex(addr)}] = {hex(int_value)}")
                    
                elif key in (DEF_MEM_MODEL_PREFIX, DEF_STACK_MODEL_PREFIX):
                    # Already handled above
                    pass
                    
                else:
                    # Might be a register name without prefix (from alias)
                    try:
                        reg = self.ctx.getRegister(key)
                        self.ctx.setConcreteRegisterValue(reg, int_value)
                        self._logger.debug(f"Set register {key} = {hex(int_value)}")
                    except Exception:
                        self._logger.debug(f"Unknown key in counterexample: {key}")
                        
            elif hasattr(key, 'getName'):
                # Triton Register object
                try:
                    # Map the register to our context
                    reg_name = key.getName()
                    reg = self.ctx.getRegister(reg_name)
                    self.ctx.setConcreteRegisterValue(reg, int_value)
                    self._logger.debug(f"Set register {reg_name} = {hex(int_value)}")
                except Exception as e:
                    self._logger.debug(f"Could not set register from object {key}: {e}")
    
    def execute(self, record_instructions: bool = False) -> ExecutionState:
        """
        Execute the loaded program.
        
        Args:
            record_instructions: If True, record executed instruction disassembly
            
        Returns:
            ExecutionState with final register/memory values
        """
        state = ExecutionState()
        
        # Set PC to entry
        self.ctx.setConcreteRegisterValue(self._pc_register, self.entry_addr)
        
        instruction_count = 0
        while instruction_count < self.max_instructions:
            pc = self.ctx.getConcreteRegisterValue(self._pc_register)
            if pc == 0:
                break
            
            try:
                # Fetch and decode instruction
                inst_bytes = self.ctx.getConcreteMemoryAreaValue(pc, 16)
                inst = Instruction(pc, inst_bytes)
                self.ctx.processing(inst)
                
                if record_instructions:
                    state.instructions.append(f"{hex(pc)}: {inst.getDisassembly()}")
                
                # Check for return instruction
                if self._is_ret_instruction(inst):
                    break
                
                instruction_count += 1
                
            except Exception as e:
                state.error = f"Execution error at {hex(pc)}: {e}"
                self._logger.debug(state.error)
                break
        
        if instruction_count >= self.max_instructions:
            state.error = f"Exceeded maximum instruction limit ({self.max_instructions})"
        
        # Capture final state
        state.final_pc = self.ctx.getConcreteRegisterValue(self._pc_register)
        state.written_addrs = set(self._write_mem)
        state.read_addrs = set(self._read_mem)
        
        # Capture register values
        for reg in self.ctx.getAllRegisters():
            try:
                if reg.isMutable() and reg.getId() == self.ctx.getParentRegister(reg).getId():
                    name = reg.getName()
                    if name not in self.arch_config.blocked_regs:
                        state.registers[name] = self.ctx.getConcreteRegisterValue(reg)
            except:
                pass
        
        # Capture written memory values
        for addr in state.written_addrs:
            state.memory[addr] = self.ctx.getConcreteMemoryValue(addr)
        
        # Get return value
        ret_reg_name = self.arch_config.default_ret_reg
        if ret_reg_name:
            try:
                ret_reg = self.ctx.getRegister(ret_reg_name)
                state.return_value = self.ctx.getConcreteRegisterValue(ret_reg)
            except:
                pass
        
        return state
    
    def _is_ret_instruction(self, inst) -> bool:
        """Check if instruction is a return instruction."""
        if self.arch == Architecture.X86_64:
            return inst.getType() == OPCODE.X86.RET
        else:  # AArch64
            return inst.getType() == OPCODE.AARCH64.RET
    
    def run_with_counterexample(
        self,
        program_path: str,
        counterexample: Dict[str, Any],
        entry_func: Optional[str] = None,
        record_instructions: bool = False
    ) -> ExecutionState:
        """
        Run a program with a counterexample input.
        
        Args:
            program_path: Path to program
            counterexample: Counterexample dictionary
            entry_func: Optional entry function name
            record_instructions: If True, record instruction trace
            
        Returns:
            Execution state after running
        """
        self.reset()
        self.load_program(program_path, entry_func)
        self.seed_context(counterexample)
        return self.execute(record_instructions)
    
    @staticmethod
    def compare_states(
        state1: ExecutionState,
        state2: ExecutionState,
        compare_registers: Optional[List[str]] = None,
        ignore_registers: Optional[List[str]] = None
    ) -> StateDiff:
        """
        Compare two execution states.
        
        Args:
            state1: First execution state
            state2: Second execution state
            compare_registers: If provided, only compare these registers
            ignore_registers: Registers to ignore in comparison
            
        Returns:
            StateDiff with all differences
        """
        diff = StateDiff()
        ignore_regs = set(ignore_registers or [])
        ignore_regs.update(['pc', 'rip', 'xzr', 'wzr', 'zr'])  # Always ignore PC variants
        
        # Compare registers
        regs1 = set(state1.registers.keys())
        regs2 = set(state2.registers.keys())
        
        if compare_registers:
            regs_to_compare = set(compare_registers)
        else:
            regs_to_compare = regs1 | regs2
        
        regs_to_compare -= ignore_regs
        
        for reg in regs_to_compare:
            in1 = reg in state1.registers
            in2 = reg in state2.registers
            
            if in1 and in2:
                v1 = state1.registers[reg]
                v2 = state2.registers[reg]
                if v1 != v2:
                    diff.register_diffs[reg] = (v1, v2)
            elif in1:
                diff.registers_only_in_1[reg] = state1.registers[reg]
            elif in2:
                diff.registers_only_in_2[reg] = state2.registers[reg]
        
        # Compare written memory
        all_addrs = state1.written_addrs | state2.written_addrs
        
        for addr in all_addrs:
            in1 = addr in state1.memory
            in2 = addr in state2.memory
            
            if in1 and in2:
                v1 = state1.memory[addr]
                v2 = state2.memory[addr]
                if v1 != v2:
                    diff.memory_diffs[addr] = (v1, v2)
            elif in1:
                diff.memory_only_in_1[addr] = state1.memory[addr]
            elif in2:
                diff.memory_only_in_2[addr] = state2.memory[addr]
        
        # Compare return values
        if state1.return_value != state2.return_value:
            diff.return_diff = (state1.return_value, state2.return_value)
        
        return diff
    
    def explain_counterexample(
        self,
        program1_path: str,
        program2_path: str,
        counterexample: Dict[str, Any],
        entry_func: Optional[str] = None,
        compare_registers: Optional[List[str]] = None,
        ignore_registers: Optional[List[str]] = None,
        record_instructions: bool = False,
        output_format: str = "text"
    ) -> str:
        """
        Explain why a counterexample causes inequivalence.
        
        Args:
            program1_path: Path to first program
            program2_path: Path to second program
            counterexample: Counterexample dictionary
            entry_func: Optional entry function name
            compare_registers: If provided, only compare these registers
            ignore_registers: Registers to ignore
            record_instructions: If True, show instruction traces
            output_format: "text" or "json"
            
        Returns:
            Explanation string (text or JSON)
        """
        # Run both programs
        state1 = self.run_with_counterexample(
            program1_path, counterexample, entry_func, record_instructions
        )
        state2 = self.run_with_counterexample(
            program2_path, counterexample, entry_func, record_instructions
        )
        
        # Compare states
        diff = self.compare_states(state1, state2, compare_registers, ignore_registers)
        
        if output_format == "json":
            return self._format_explanation_json(
                counterexample, program1_path, program2_path,
                state1, state2, diff, record_instructions
            )
        else:
            return self._format_explanation_text(
                counterexample, program1_path, program2_path,
                state1, state2, diff, record_instructions
            )
    
    def _format_explanation_text(
        self,
        cex: Dict[str, Any],
        path1: str,
        path2: str,
        state1: ExecutionState,
        state2: ExecutionState,
        diff: StateDiff,
        show_instructions: bool
    ) -> str:
        """Format explanation as human-readable text."""
        lines = []
        
        lines.append("=" * 70)
        lines.append("COUNTEREXAMPLE ANALYSIS")
        lines.append("=" * 70)
        
        # Input state
        lines.append("\n--- INPUT STATE (Counterexample) ---")
        
        # Collect register inputs from various key formats
        reg_inputs = {}
        for k, v in cex.items():
            # Get integer value
            if hasattr(v, 'getValue'):
                int_val = v.getValue()
            elif isinstance(v, int):
                int_val = v
            else:
                continue
            
            # Handle different key types
            if isinstance(k, str) and k.startswith(REG_PREFFIX):
                reg_name = k[len(REG_PREFFIX):]
                reg_inputs[reg_name] = int_val
            elif isinstance(k, str) and not k.startswith(MEM_MODEL_PREFIX) and not k.startswith(STACK_MODEL_PREFIX) and k not in (DEF_MEM_MODEL_PREFIX, DEF_STACK_MODEL_PREFIX):
                # Might be a register alias
                if not k.startswith('memory') and not k.startswith('stack') and not k.startswith('def'):
                    reg_inputs[k] = int_val
            elif hasattr(k, 'getName'):
                # Triton Register object
                reg_inputs[k.getName()] = int_val
        
        if reg_inputs:
            lines.append("Registers:")
            for reg_name, val in sorted(reg_inputs.items()):
                lines.append(f"  {reg_name} = {hex(val)}")
        
        # Memory
        mem_inputs = {}
        for k, v in cex.items():
            if isinstance(k, str) and k.startswith(MEM_MODEL_PREFIX):
                if hasattr(v, 'getValue'):
                    int_val = v.getValue()
                elif isinstance(v, int):
                    int_val = v
                else:
                    continue
                addr = k[len(MEM_MODEL_PREFIX):]
                mem_inputs[addr] = int_val
        
        if mem_inputs:
            lines.append("Memory:")
            for addr, val in sorted(mem_inputs.items()):
                lines.append(f"  [0x{addr}] = {hex(val)}")
        
        # Stack
        stack_inputs = {}
        for k, v in cex.items():
            if isinstance(k, str) and k.startswith(STACK_MODEL_PREFIX):
                if hasattr(v, 'getValue'):
                    int_val = v.getValue()
                elif isinstance(v, int):
                    int_val = v
                else:
                    continue
                addr = k[len(STACK_MODEL_PREFIX):]
                stack_inputs[addr] = int_val
        
        if stack_inputs:
            lines.append("Stack:")
            for addr, val in sorted(stack_inputs.items()):
                lines.append(f"  [0x{addr}] = {hex(val)}")
        
        # Execution traces
        if show_instructions:
            lines.append(f"\n--- EXECUTION TRACE: {os.path.basename(path1)} ---")
            for inst in state1.instructions[:50]:  # Limit output
                lines.append(f"  {inst}")
            if len(state1.instructions) > 50:
                lines.append(f"  ... ({len(state1.instructions) - 50} more)")
            if state1.error:
                lines.append(f"  [ERROR] {state1.error}")
            
            lines.append(f"\n--- EXECUTION TRACE: {os.path.basename(path2)} ---")
            for inst in state2.instructions[:50]:
                lines.append(f"  {inst}")
            if len(state2.instructions) > 50:
                lines.append(f"  ... ({len(state2.instructions) - 50} more)")
            if state2.error:
                lines.append(f"  [ERROR] {state2.error}")
        
        # Output differences
        lines.append("\n--- OUTPUT STATE DIFFERENCES ---")
        
        if not diff.has_differences():
            lines.append("  No differences detected in output state!")
            lines.append("  (This may indicate precondition was violated or")
            lines.append("   comparison didn't include all relevant outputs)")
        else:
            # Return value difference
            if diff.return_diff:
                v1, v2 = diff.return_diff
                lines.append(f"\nReturn Value Difference:")
                lines.append(f"  {os.path.basename(path1)}: {hex(v1) if v1 is not None else 'N/A'}")
                lines.append(f"  {os.path.basename(path2)}: {hex(v2) if v2 is not None else 'N/A'}")
            
            # Register differences
            if diff.register_diffs:
                lines.append(f"\nRegister Differences:")
                for reg, (v1, v2) in sorted(diff.register_diffs.items()):
                    lines.append(f"  {reg}:")
                    lines.append(f"    {os.path.basename(path1)}: {hex(v1)}")
                    lines.append(f"    {os.path.basename(path2)}: {hex(v2)}")
            
            # Memory differences
            if diff.memory_diffs:
                lines.append(f"\nMemory Differences:")
                for addr, (v1, v2) in sorted(diff.memory_diffs.items()):
                    lines.append(f"  [{hex(addr)}]:")
                    lines.append(f"    {os.path.basename(path1)}: {hex(v1)}")
                    lines.append(f"    {os.path.basename(path2)}: {hex(v2)}")
            
            # Memory only in one program
            if diff.memory_only_in_1:
                lines.append(f"\nMemory only written by {os.path.basename(path1)}:")
                for addr, v in sorted(diff.memory_only_in_1.items()):
                    lines.append(f"  [{hex(addr)}] = {hex(v)}")
            
            if diff.memory_only_in_2:
                lines.append(f"\nMemory only written by {os.path.basename(path2)}:")
                for addr, v in sorted(diff.memory_only_in_2.items()):
                    lines.append(f"  [{hex(addr)}] = {hex(v)}")
        
        lines.append("\n" + "=" * 70)
        
        return "\n".join(lines)
    
    def _format_explanation_json(
        self,
        cex: Dict[str, Any],
        path1: str,
        path2: str,
        state1: ExecutionState,
        state2: ExecutionState,
        diff: StateDiff,
        show_instructions: bool
    ) -> str:
        """Format explanation as JSON."""
        result = {
            "input": {
                "registers": {},
                "memory": {},
                "stack": {}
            },
            "program1": {
                "path": path1,
                "final_pc": hex(state1.final_pc),
                "return_value": hex(state1.return_value) if state1.return_value is not None else None,
                "error": state1.error
            },
            "program2": {
                "path": path2,
                "final_pc": hex(state2.final_pc),
                "return_value": hex(state2.return_value) if state2.return_value is not None else None,
                "error": state2.error
            },
            "differences": {
                "has_differences": diff.has_differences(),
                "return_value": None,
                "registers": {},
                "memory": {}
            }
        }
        
        # Input state - handle different key formats
        for k, v in cex.items():
            # Get integer value
            if hasattr(v, 'getValue'):
                int_val = v.getValue()
            elif isinstance(v, int):
                int_val = v
            else:
                continue
            
            if isinstance(k, str):
                if k.startswith(REG_PREFFIX):
                    result["input"]["registers"][k[len(REG_PREFFIX):]] = hex(int_val)
                elif k.startswith(MEM_MODEL_PREFIX):
                    result["input"]["memory"][k[len(MEM_MODEL_PREFIX):]] = hex(int_val)
                elif k.startswith(STACK_MODEL_PREFIX):
                    result["input"]["stack"][k[len(STACK_MODEL_PREFIX):]] = hex(int_val)
                elif k not in (DEF_MEM_MODEL_PREFIX, DEF_STACK_MODEL_PREFIX) and not k.startswith('memory') and not k.startswith('stack') and not k.startswith('def'):
                    # Might be a register alias
                    result["input"]["registers"][k] = hex(int_val)
            elif hasattr(k, 'getName'):
                # Triton Register object
                result["input"]["registers"][k.getName()] = hex(int_val)
        
        # Differences
        if diff.return_diff:
            v1, v2 = diff.return_diff
            result["differences"]["return_value"] = {
                "program1": hex(v1) if v1 is not None else None,
                "program2": hex(v2) if v2 is not None else None
            }
        
        for reg, (v1, v2) in diff.register_diffs.items():
            result["differences"]["registers"][reg] = {
                "program1": hex(v1),
                "program2": hex(v2)
            }
        
        for addr, (v1, v2) in diff.memory_diffs.items():
            result["differences"]["memory"][hex(addr)] = {
                "program1": hex(v1),
                "program2": hex(v2)
            }
        
        # Instructions if requested
        if show_instructions:
            result["program1"]["instructions"] = state1.instructions
            result["program2"]["instructions"] = state2.instructions
        
        return json.dumps(result, indent=2)


def explain_inequivalence(
    program1_path: str,
    program2_path: str,
    counterexample: Union[Dict[str, Any], str],
    arch: Architecture = Architecture.AARCH64,
    entry_func: Optional[str] = None,
    show_instructions: bool = False,
    output_format: str = "text"
) -> str:
    """
    Convenience function to explain why a counterexample causes inequivalence.
    
    Args:
        program1_path: Path to first program
        program2_path: Path to second program
        counterexample: Counterexample dict or path to JSON file
        arch: Target architecture
        entry_func: Optional entry function name
        show_instructions: If True, show instruction traces
        output_format: "text" or "json"
        
    Returns:
        Explanation string
    """
    # Load counterexample from file if needed
    if isinstance(counterexample, str):
        with open(counterexample, 'r') as f:
            counterexample = json.load(f)
    
    sandbox = Sandbox(arch=arch)
    return sandbox.explain_counterexample(
        program1_path,
        program2_path,
        counterexample,
        entry_func=entry_func,
        record_instructions=show_instructions,
        output_format=output_format
    )
