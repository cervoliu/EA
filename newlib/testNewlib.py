import os
from engineParams import EngineParams
from triton import SOLVER
from src.regressionChecker import RegressionChecker

newlib_dir = os.path.expanduser(f"~/newlib-bench/newlib-x64-elf")

# benchmarks = ["mbtowc"]
benchmarks = []
with open(os.path.expanduser("~/newlib-bench/bench.simp"), "r") as f:
    benchmarks = [line.strip() for line in f.readlines()]

engineParams = EngineParams(loopBound=4, callBound=1, solverTimeout=60 * 1000)

if __name__ == "__main__":
    for func in benchmarks:
        source = f"{newlib_dir}/{func}/gcc-O0/{func}.elf"
        targets = [f"{newlib_dir}/{func}/gcc-O{i}/{func}.elf" for i in range(1, 4)] + [f"{newlib_dir}/{func}/clang-O{i}/{func}.elf" for i in range(0, 4)]
        targets = [target for target in targets if os.path.exists(target)]
        checker = RegressionChecker(source, targets, engineParams)
        results = checker.check()
        print(f"Function {func}: {results}")