# Memory Handling in the Symbolic Execution Engine

This document describes how the symbolic execution engine models and handles memory during program analysis and equivalence checking.

## Overview

The engine uses a **flat SMT array** as the primary memory model, with an optional **dedicated stack array** for stack operations. Memory is represented symbolically, allowing the solver to reason about all possible memory states during equivalence checking.

## Memory Architecture

### Core Memory Model

1. **Symbolic Memory Array**: The primary memory is modeled as an SMT array (`Array<BitVec64, BitVec8>`), where addresses are 64-bit and values are 8-bit bytes. Memory reads generate `select` operations and writes generate `store` operations on this array.

2. **Concrete Memory**: Triton maintains a separate concrete memory store for actual execution. Values loaded from ELF sections are placed here.

3. **Stack Array Mode** (optional): When enabled via `enableStackArray()`, stack operations use a separate SMT array. This can improve solver performance by isolating stack memory from heap/global memory.

## ELF Section Handling

When loading an ELF binary, the engine handles different sections as follows:

| Section | Loaded to Memory | Solver Constraints | Description |
|---------|-----------------|-------------------|-------------|
| `.text` | ✅ Yes | N/A | Executable code |
| `.rodata` | ✅ Yes | ✅ Constrained | Read-only data (constants, string literals) |
| `.data` | ✅ Yes | ✅ Constrained | Initialized global/static variables |
| `.bss` | ✅ Yes (zeros) | ✅ Constrained (to 0) | Uninitialized globals (zero-initialized per C standard) |

### Section Loading Details

**`.text` Section**:
- Loaded into concrete memory at its virtual address
- Contains executable instructions
- Multiple `.text` sections are merged into a contiguous region

**`.rodata` Section**:
- Loaded into concrete memory
- **Solver constraints added**: Each byte is constrained to equal its binary value
- This prevents the solver from assigning arbitrary values to read-only memory during equivalence checking

**`.data` Section**:
- Loaded into concrete memory with initialized values from the binary
- **Solver constraints added**: Each byte is constrained to its initial value
- Ensures both programs under comparison start with identical global state

**`.bss` Section**:
- Loaded into concrete memory as **zero-filled** bytes
- **Solver constraints added**: Each byte is constrained to 0
- Per C standard, uninitialized global/static variables are zero-initialized

## Memory Constraints for Equivalence Checking

During equivalence checking, memory constraints ensure that:

1. **Both programs see the same initial memory state**: The `.rodata`, `.data`, and `.bss` constraints force the solver to use the correct binary values when evaluating memory reads.

2. **Read-only memory cannot be modified**: By constraining `.rodata` to fixed values, any attempt by the solver to find counterexamples involving different constant values will fail.

3. **Global variables start with correct values**: Without `.data` constraints, the solver could assign arbitrary values to global variables, potentially causing false inequivalence reports.

### Constraint Extraction

The engine extracts memory constraints in two places:

1. **`SymbolicExecutor.load_elf()`**: Adds preconditions (`pre_cond`) for `.rodata` bytes during symbolic execution.

2. **`SymbolicEngine._extract_rodata_constraints()`**: Extracts constraints for `.rodata`, `.data`, and `.bss` sections into `_rodata_constraints` for use during equivalence checking.

## Address Aliasing

Memory aliasing (when two pointers may refer to the same location) is handled heuristically in the forked Triton backend. The default behavior treats memory symbolically, allowing the solver to consider aliasing possibilities.

## Limitations

1. **No dynamic memory allocation**: The engine does not support `malloc`/`free` or any syscalls. Programs must not perform dynamic memory allocation.

2. **No memory-mapped I/O**: Hardware registers or memory-mapped peripherals are not modeled.

3. **Fixed section addresses**: The engine assumes `.data` and `.bss` sections are at the same addresses across binaries being compared. This is typically ensured by the linker script.

## Example: How a Memory Read is Handled

Consider a function that reads a global variable:

```c
int global_var = 42;  // In .data section at address 0x500000
int foo() { return global_var; }
```

1. **Loading**: The value `42` (0x2A) is loaded into concrete memory at 0x500000.

2. **Constraint**: A constraint `mem[0x500000] == 0x2A` is added.

3. **Execution**: When the instruction reads from 0x500000, it generates a symbolic expression `select(mem_array, 0x500000)`.

4. **Equivalence Checking**: The solver, constrained by `mem[0x500000] == 0x2A`, knows this read must return 42.

## Configuration

```python
engine = SymbolicEngine(arch=Architecture.X86_64)
engine.enableStackArray()  # Use separate stack array
engine.setCheckMode(engine.CHECKMODE.WHOLEMEM)  # Check full memory equivalence
```

## Files

- `src/symbolic_engine/symbolic_executor.py`: `load_elf()` handles section loading
- `src/symbolic_engine/engine.py`: `_extract_rodata_constraints()` extracts memory constraints
- `src/symbolic_engine/engine.py`: `get_preconditions()` returns constraints for solver
