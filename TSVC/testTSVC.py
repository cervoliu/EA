from src.symbolic_engine import SymbolicEngine, SolveMethod, Architecture

baseline_bin = f"TSVC/baseline.bin"
gcc_bin = f"TSVC/gcc.bin"
llvm_bin = f"TSVC/llvm.bin"

benchmarks = [
        "s000", "s111", "s1112", "s112",
        # "s121", "s1221", "s122", "s1251", "s127", "s1281",
        # "s1351", "s162", "s173", "s176",
        # "s2244", "s243", "s251", "s3251", "s351", "s452", "s453",
        # "sum1d", "vdotr", "vpvpv", "vpv", "vpvts", "vpvtv", "vtv", "vtvtv"
    ]

engine = SymbolicEngine(arch=Architecture.X86_64)

def resetEngine(entry_func):
    global engine
    engine = SymbolicEngine(arch=Architecture.X86_64)
    engine.setEntryFunc(entry_func)
    engine.enableStackArray()
    engine.setSolver('z3')
    engine.setSolveMethod(SolveMethod.EMPTY)
    engine.setCheckMode(engine.CHECKMODE.WHOLEMEM)
    engine.logger.setLevel("INFO")
    engine.setPreCondFile(f"TSVC/rdi.spec")
    engine.setLoopBound(4)
    engine.setSolverTimeOut(60 * 1000)

if __name__ == "__main__":
    res = []
    for f in benchmarks:
        print(f"Checking function {f}")
        resetEngine(f)
        baseline_res = engine.symbolicExecution(baseline_bin)
        gcc_res = engine.symbolicExecution(gcc_bin)
        llvm_res = engine.symbolicExecution(llvm_bin)
        
        try:
            res_baseline_gcc, _ = engine.checkResultEquivalence(baseline_res, gcc_res)
        except TimeoutError:
            res_baseline_gcc = "Timeout"
        except Exception as e:
            print(f"Error checking function {f} with gcc: {e}")
            res_baseline_gcc = "Error"
        try:
            res_baseline_llvm, _ = engine.checkResultEquivalence(baseline_res, llvm_res)
        except TimeoutError:
            res_baseline_llvm = "Timeout"
        except Exception as e:
            print(f"Error checking function {f} with llvm: {e}")
            res_baseline_llvm = "Error"
        res.append((f, res_baseline_llvm, res_baseline_gcc))

    print("\n\nFinal Result:")
    with open("TSVC/results.txt", "w") as f_out:
        for r in res:
            result_line = f"Function {r[0]}: baseline vs llvm: {r[1]}, baseline vs gcc: {r[2]}"
            print(result_line)
            f_out.write(result_line + "\n")