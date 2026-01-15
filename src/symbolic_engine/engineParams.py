import argparse
from typing import NamedTuple
from triton import SOLVER

class EngineParams(NamedTuple):
    loopBound: int = 4
    callBound: int = 1
    solverTimeout: int = 0
    disableSimplify: bool = False
    stackArray: bool = True
    solver: SOLVER = SOLVER.Z3

parser = argparse.ArgumentParser(description='Engine parameters.')
parser.add_argument('--loopBound', '-lb', type=int, default=4, help='Loop bound for symbolic execution (default: 4)')
parser.add_argument('--callBound', '-cb', type=int, default=1, help='Call bound for symbolic execution (default: 1)')
parser.add_argument('--solverTimeout', '-sto', type=int, default=0, help='SMT solver timeout for a single check in milliseconds (default: 0 -- no timeout)')
parser.add_argument('--disableSimplify', '-ds', action='store_true', help='Disable expression simplification (default: off)')
parser.add_argument('--stackArray', '-sa', action='store_false', help='Disable stack arrays (default: on)')
parser.add_argument('--solver', '-s', type=str, choices=['z3', 'bitwuzla'], default='z3', help='The smt solver (z3/bitwuzla). Default to z3.')