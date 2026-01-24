## Overview

- Use the python virtual environment in `/home/cervol/EA/.venv`
- Ensure the refactored code could pass tests (under `src/test`).

## Feature Enhancement and Bug Fixes

### Issue #1:

Problem: The solver was returning counterexamples with arbitrary values assigned to memory addresses in the `.rodata` (read-only data) section. This shouldn't happen because rodata is constant - it's part of the program binary and cannot change at runtime.

Root Cause: The `symbolicExecution()` method creates a `SymbolicExecutor` which internally handles rodata constraints during execution, but the engine's `_rodata_constraints` dictionary was never populated. When `get_preconditions()` was called during equivalence checking, it returned an empty set of rodata constraints, allowing the solver to assign arbitrary values to those memory addresses.

Fix Applied: Added an `_extract_rodata_constraints()` method to `engine.py:792` that:
- Uses lief to parse the ELF binary
- Finds the .rodata section
- Extracts all rodata memory addresses and their byte values
- Stores them in self._rodata_constraints

### Issue #2:

Changes Made:

1. `symbolic_executor.py` - `load_elf()` method:
    - Added loading of `.data` section (initialized global/static variables) with their binary values
    - Added loading of `.bss` section (uninitialized globals) with zero-initialized values
Both sections are now loaded into concrete memory for correct execution

2. `engine.py` - `_extract_rodata_constraints()` method:
    - Extended to extract constraints for `.data` section (initialized values)
    - Extended to extract constraints for `.bss` section (zero values)

These constraints are used during equivalence checking to ensure the solver assigns correct memory values.


### Issue #3

Problem: RPC (Path Compatiblity Cache) does not take into account precondition. This may lead to error when precondition differs across regression checking versions (most possibly different `.rodata` layout). 

Fixes:

In `equiv_checker.py`, include `self.pre_cond` as part of the key of RPC.
