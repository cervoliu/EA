import argparse
from typing import NamedTuple
from triton import SOLVER
from architecture import Architecture

class EngineParams(NamedTuple):
    arch: Architecture = Architecture.X86_64
    loopBound: int = 4
    callBound: int = 1
    smtTimeout: int = 3000  # in milliseconds
    stackArray: bool = True
    solver: SOLVER = SOLVER.Z3