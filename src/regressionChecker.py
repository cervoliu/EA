from typing import List
from checkResult import CheckResultAggregator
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

    def check(self) -> CheckResultAggregator:
        aggregator = CheckResultAggregator()
        source_result = self.engine.symbolicExecution(self.source)
        for target in self.targets:
            target_result = self.engine.symbolicExecution(target)
            res = self.engine.checkResultEquivalence(source_result, target_result)
            aggregator.add(res)
        return aggregator