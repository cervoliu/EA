## Overview

- Use the python virtual environment in `/home/cervol/EA/.venv`
- Ensure the refactored code could pass tests (under `src/test`).

## Bug Fixes

### Issue #1:

Problem: The solver was returning counterexamples with arbitrary values assigned to memory addresses in the `.rodata` (read-only data) section. This shouldn't happen because rodata is constant - it's part of the program binary and cannot change at runtime.

Root Cause: The `symbolicExecution()` method creates a `SymbolicExecutor` which internally handles rodata constraints during execution, but the engine's `_rodata_constraints` dictionary was never populated. When `get_preconditions()` was called during equivalence checking, it returned an empty set of rodata constraints, allowing the solver to assign arbitrary values to those memory addresses.

Fix Applied: Added an `_extract_rodata_constraints()` method to `engine.py:792` that:
- Uses lief to parse the ELF binary
- Finds the .rodata section
- Extracts all rodata memory addresses and their byte values
- Stores them in self._rodata_constraints