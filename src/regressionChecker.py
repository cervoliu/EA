from typing import List
from src.checkResult import CheckResult
from checkX86_64 import symbolic_engine
from engineParams import EngineParams

class RegressionChecker:
    """
    Regression Bounded Equivalence Checker for x86-64 binary programs.
    """
    def __init__(self, source: str, targets: List[str], engineParams: EngineParams):
        self.source = source
        self.targets = targets
        self.engineParams = engineParams
        self.engine = symbolic_engine(
            loopBound=engineParams.loopBound,
            callBound=engineParams.callBound,
            sto=engineParams.smtTimeout,
            stackArray=engineParams.stackArray,
            solver=engineParams.solver,
            useSimplify=not engineParams.disableSimplify,
            # modelReuse=True,
            # modelGeneralize=True
        )

    def check(self) -> List[CheckResult]:
        results = []
        for target in self.targets:
            res, model = self.engine.check2AsmEquivalence(self.source, target)
            results.append(res)
        return results