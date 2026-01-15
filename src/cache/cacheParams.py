import argparse
from typing import NamedTuple

class CacheParams(NamedTuple):
    trivialCache: bool = False
    redundantCache: bool = False
    unsatCoreCache: bool = False
    equivalentPathCache: bool = False
    inequivalentPathCache: bool = False
    RUC: bool = False
    RPC: bool = False
    modelReuse: bool = False
    variableElimination: bool = False
    intervalDigging: bool = False

parser = argparse.ArgumentParser(description='cache parameters for regression checking')
# cache
parser.add_argument('--unsatCoreCache', '-uc', action='store_true', help='Enable unsat core cache. (default off).')
parser.add_argument('--EquivalentPathCache', '-epc', action='store_true', help='Enable equivalent path projection cache. (default off).')
parser.add_argument('--InequivalentPathCache', '-ipc', action='store_true', help='Enable inequivalent path projection cache. (default off).')
parser.add_argument('--RPCache', '-rpc', action='store_true', help='Enable path compatibility cache. (default off).')
parser.add_argument('--RUCCache', '-ruc', action='store_true', help='Enable unsat core cache for compatibility check. (default off).')
parser.add_argument('--modelReuse', '-mr', action='store_true', help='Enable model reuse. (default off).')
parser.add_argument('--modelGeneralize', '-mg', action='store_true', help='Enable model generalization. (default off).')