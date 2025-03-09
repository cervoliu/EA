import os
import seaborn as sns
import matplotlib.pyplot as plt
import pandas as pd
import numpy as np
from readlog import LogEntry, parse_log_file

def compare_results(res1: list[LogEntry], res2: list[LogEntry], label1: str, label2: str):
    print(len(res1), len(res2))
    assert len(res1) == len(res2) and "log results not aligned"
    res1 = sorted(res1, key=lambda x: x.function_name)
    res2 = sorted(res2, key=lambda x: x.function_name)
    error_case_cnt, timeout_case_cnt = 0, 0
    better_cnt, worse_cnt = 0, 0
    runtime_speedup, solvertime_speedup = [], []
    runtime_1, runtime_2 = [], []
    solvertime_1, solvertime_2 = [], []
    for entry1, entry2 in zip(res1, res2):
        assert entry1.function_name == entry2.function_name and "log results not aligned"
        
        hasError = entry1.counts['ERROR'] > 0 or entry2.counts['ERROR'] > 0
        hasTimeout = entry1.counts['TIMEOUT'] > 0 or entry2.counts['TIMEOUT'] > 0
        error_case_cnt += hasError
        timeout_case_cnt += hasTimeout
        if hasError or hasTimeout: continue

        runtime_1.extend(entry1.runtimes)
        runtime_2.extend(entry2.runtimes)
        solvertime_1.extend(entry1.solver_times)
        solvertime_2.extend(entry2.solver_times)

        runtime_mean_1 = entry1.runtime_stats['mean']
        runtime_mean_2 = entry2.runtime_stats['mean']
        if runtime_mean_1 > runtime_mean_2:
            better_cnt += 1
        elif runtime_mean_1 < runtime_mean_2:
            worse_cnt += 1
        
        runtime_speedup.append(runtime_mean_1 / runtime_mean_2)

        solvertime_mean_1 = entry1.solver_time_stats['mean']
        solvertime_mean_2 = entry2.solver_time_stats['mean']

        if solvertime_mean_2 > 0:
            solvertime_speedup.append(solvertime_mean_1 / solvertime_mean_2)
    
    print(f"Error cnt: {error_case_cnt}, rate: {error_case_cnt / len(res1)}")
    print(f"Timeout cnt: {timeout_case_cnt}, rate: {timeout_case_cnt / len(res1)}")
    print(f"Better cnt: {better_cnt}, rate: {better_cnt / len(res1)}")
    print(f"Worse cnt: {worse_cnt}, rate: {worse_cnt / len(res1)}")
    print(f"Runtime Speedup mean: {sum(runtime_speedup) / len(runtime_speedup)}")
    print(f"Runtime Speedup max: {max(runtime_speedup)}")
    print(f"Runtime Speedup min: {min(runtime_speedup)}")
    print(f"Solvertime Speedup mean: {sum(solvertime_speedup) / len(solvertime_speedup)}")
    print(f"Solvertime Speedup max: {max(solvertime_speedup)}")
    print(f"Solvertime Speedup min: {min(solvertime_speedup)}")

    plot_bipartite(pd.Series(runtime_1), pd.Series(runtime_2), 'Runtime bipartite', label1, label2)
    plot_bipartite(pd.Series(solvertime_1), pd.Series(solvertime_2), 'Solver Time bipartite', label1, label2)

def plot_bipartite(y, x, title, label1, label2):
    plt.figure(figsize=(6, 6))
    plt.scatter(x, y, marker="x", alpha=0.7)

    max_val = max(y.max(), x.max())

    dots = np.linspace(0, max_val, 100)
    plt.plot(dots, dots, 'k--')  # 'k--' 代表黑色虚线
    
    plt.title(title)
    plt.ylabel(label1)
    plt.xlabel(label2)
    plt.xscale('log')
    plt.yscale('log')
    plt.grid(True)

    save_path = f"./figures/{label1}-{label2}/"
    if not os.path.exists(save_path):
        os.makedirs(save_path)
    plt.savefig(f'{save_path}/{title}.png')

if __name__ == "__main__":
    res_none = parse_log_file("experiment/clean-60s-none-v1/overall.log")
    v0 = parse_log_file("experiment/clean-60s-rc/overall.log")
    v1 = parse_log_file("experiment/clean-60s-rc-tc/overall.log")
    v2 = parse_log_file("experiment/clean-60s-rc-tc-pc/overall.log")
    v3 = parse_log_file("experiment/clean-60s-rc-tc-pc-uc/overall.log")
    v3_split = parse_log_file("experiment/clean-60s-rc-tc-pc-uc-split/overall.log")
    compare_results(res_none, v0, "none", "v0")
    compare_results(res_none, v1, "none", "v1")
    compare_results(res_none, v2, "none", "v2")
    compare_results(res_none, v3, "none", "v3")
    compare_results(res_none, v3_split, "none", "v3_split")
