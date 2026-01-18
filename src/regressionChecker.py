from typing import List
from src.checkResult import CheckResult
from symbolic_engine import SymbolicEngine, Architecture
from engineParams import EngineParams

class RegressionChecker:
    """
    Regression Bounded Equivalence Checker for x86-64 binary programs.
    """
    def __init__(self, source: str, targets: List[str], engineParams: EngineParams):
        self.source = source
        self.targets = targets
        self.engineParams = engineParams
        self.engine = SymbolicEngine(
            arch=Architecture.X86_64,
            bound=engineParams.loopBound,
            callBound=engineParams.callBound,
            sto=engineParams.smtTimeout,
            stackArray=engineParams.stackArray,
            solver=engineParams.solver,
            useSimplify=not engineParams.disableSimplify,
        )

    def check(self) -> List[CheckResult]:
        results = []
        for target in self.targets:
            res, model = self.engine.check2AsmEquivalence(self.source, target)
            results.append(res)
        return results