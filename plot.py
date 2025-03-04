import os
import seaborn as sns
import matplotlib.pyplot as plt
import pandas as pd
import numpy as np
from readlog import LogEntry, parse_log_file

runtime_1 = []
runtime_2 = []
solvertime_1 = []
solvertime_2 = []

def extract_dataFrame_from_results(results1: list[LogEntry], results2: list[LogEntry]):
    for entry1, entry2 in zip(results1, results2):
        assert entry1.function_name == entry2.function_name and "log results not aligned"
        hasError = entry1.counts.get('ERROR', 0) > 0 or entry2.counts.get('ERROR', 0) > 0
        hasTimeout = entry1.counts.get('TIMEOUT', 0) > 0 or entry2.counts.get('TIMEOUT', 0) > 0
        if hasError:
            continue
        if hasTimeout:
            continue

        for t in entry1.runtimes:
            runtime_1.append(t)
        for t in entry2.runtimes:
            runtime_2.append(t)

        for t in entry1.solver_times:
            solvertime_1.append(t)
        for t in entry2.solver_times:
            solvertime_2.append(t)

def plot_bipartite(y, x, title):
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
    plt.savefig(f'{save_path}/{title}.png')

save_path = "./figures/uc-cacheSimp/"
if not os.path.exists(save_path):
    os.makedirs(save_path)
else:
    for file in os.listdir(save_path):
        os.remove(f"{save_path}/{file}")
label1 = 'No Optimization'
label2 = '-uc cacheSimp'

# Example usage
if __name__ == "__main__":
    result1 = parse_log_file("experiment/clean-60s-none/overall.log")
    result2 = parse_log_file("experiment/clean-60s-uc-cacheSimplify/overall.log")

    result1 = sorted(result1, key=lambda x: x.function_name)
    result2 = sorted(result2, key=lambda x: x.function_name)

    extract_dataFrame_from_results(result1, result2)

    plot_bipartite(pd.Series(runtime_1), pd.Series(runtime_2), 'Runtime bipartite')
    plot_bipartite(pd.Series(solvertime_1), pd.Series(solvertime_2), 'Solver Time bipartite')