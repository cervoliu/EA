from enum import Enum, auto
import json
import os

class CheckStatus(Enum):
    EQUIV = auto()
    INEQUIV = auto()
    UNKNOWN = auto() # No available path collected for comparison 
    TIMEOUT = auto()
    ERROR = auto()

class CheckResult:
    def __init__(self, status: CheckStatus,
                 runtime: float = 0.0,
                 solvertime: float = 0.0,
                 solvercalls: int = 0,
                 simptime: float = 0.0,
                 simpcalls: int = 0,
                 message: str = ""):
        self.status = status
        self.runtime = runtime
        self.solvertime = solvertime
        self.solvercalls = solvercalls
        self.simptime = simptime
        self.simpcalls = simpcalls
        self.message = message

    def __str__(self):
        # abnormal ends
        if self.status in (CheckStatus.TIMEOUT, CheckStatus.ERROR, CheckStatus.UNKNOWN):
            detail = self.message or ""
            return f"Result: {self.status.name}: {detail}".rstrip()
        # normal ends
        return  f"Result: status={self.status.name}\n" + \
                f"runtime={self.runtime}\n" + \
                f"solvertime={self.solvertime}\n" + \
                f"solvercalls={self.solvercalls}\n" + \
                f"simptime={self.simptime}\n" + \
                f"simpcalls={self.simpcalls}\n"
        
class CheckResultAggregator:
    def __init__(self):
        self.counts = {status: 0 for status in CheckStatus}
        self.runtimes = []
        self.solvertimes = []
        self.solvercalls = 0
        self.simptimes = []
        self.simpcalls = 0

    def add(self, result: CheckResult):
        self.counts[result.status] += 1
        # Only collect runtime for equivalence checks that completed successfully.
        if result.status in (CheckStatus.EQUIV, CheckStatus.INEQUIV):
            self.runtimes.append(result.runtime)
            self.solvertimes.append(result.solvertime)
            self.solvercalls += result.solvercalls
            self.simptimes.append(result.simptime)
            self.simpcalls += result.simpcalls

    def stats(self, timelist: list):
        n = len(timelist)
        if n == 0:
            return {
                "total": 0,
                "mean": 0,
                "median": 0,
                "min": 0,
                "max": 0,
            }
        return {
            "total": sum(timelist),
            "mean": sum(timelist) / n,
            "median" : sorted(timelist)[n // 2],
            "min": min(timelist),
            "max": max(timelist),
        }

    def __str__(self):
        countTable = {status.name: count for status, count in self.counts.items()}
        return f"Counts: {countTable}\n" + \
               f"Runtimes: {self.runtimes}\n" + \
               f"Runtime Stats: {self.stats(self.runtimes)}\n" + \
               f"Solver times: {self.solvertimes}\n" + \
               f"Solver time Stats: {self.stats(self.solvertimes)}\n" + \
               f"Total solver calls: {self.solvercalls}\n" + \
               f"Simp times: {self.simptimes}\n" + \
               f"Simp time Stats: {self.stats(self.simptimes)}\n" + \
               f"Total simp calls: {self.simpcalls}\n"