## Overview
- Please use the python virtual environment in `/home/cervol/EA/.venv`
- You are allowed to break existing interface, as long as you change the relevant code accordingly (e.g. tests)
- Please ensure the refactored code could pass tests.

## Specific Points
- There're separate engine for X86-64 (`checkX86_64`) and AArch64 (`checkAArch64_SE_WIP`). There're many redundant code shared between the two, since they share arch-independent logic. It is better to make architecture as a parameter. 
- We should use ad-hoc logger for different components. Maybe we should make the logging system as a component?
- We want to track the time used in concolic execution and in equivalence checking, respectively. So the time tracker should be a independent component.
- During equivalence checking, the checker leverages a lot of cache optimizations which deserve a dedicated component.
- The symbolic engine itself is used for concolic execution a given binary program and returns its results (in SMT formulas). It should be apart from the equivalence checker.