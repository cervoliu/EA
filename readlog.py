import re
import os
import ast
import pandas as pd

class LogEntry:
    def __init__(self, function_name):
        self.function_name = function_name
        self.counts = {}
        self.runtimes = []
        self.runtime_stats = {}
        self.solver_times = []
        self.solver_time_stats = {}
        self.total_solver_calls = 0

    def __repr__(self):
        return (f"LogEntry(function_name={self.function_name}, counts={self.counts}, "
                f"runtimes={self.runtimes}, runtime_stats={self.runtime_stats}, "
                f"solver_times={self.solver_times}, solver_time_stats={self.solver_time_stats}, "
                f"total_solver_calls={self.total_solver_calls})")

def parse_log_file(file_path: str) -> list[LogEntry]:
    results = []
    current_entry = None

    # 正则表达式匹配模式
    func_pattern = r"INFO - Checking function (\w+)"
    counts_pattern = r"Counts: ({.*?})"
    runtimes_pattern = r"Runtimes: (\[.*?\])"
    runtime_stats_pattern = r"Runtime Stats: ({.*?})"
    solver_times_pattern = r"Solver times: (\[.*?\])"
    solver_time_stats_pattern = r"Solver time Stats: ({.*?})"
    total_solver_calls_pattern = r"Total solver calls: (\d+)"
    unsat_core_hit_cnt_pattern = r"unsatCore Cache hit cnt: (\d+)"
    unsat_core_miss_cnt_pattern = r"unsatCore Cache miss cnt: (\d+)"

    total_hit_cnt = 0
    total_miss_cnt = 0

    with open(file_path, 'r') as f:
        for line in f:
            # 匹配函数名
            func_match = re.search(func_pattern, line)
            if func_match:
                if current_entry:
                    results.append(current_entry)
                func_name = func_match.group(1)
                # rename 'nan' due to strange bug in excel
                if func_name == "nan": func_name = "nan_"
                current_entry = LogEntry(func_name)
                continue

            # 匹配状态统计信息
            counts_match = re.search(counts_pattern, line)
            if counts_match:
                current_entry.counts = ast.literal_eval(counts_match.group(1))
                continue

            # 匹配运行时间列表
            runtimes_match = re.search(runtimes_pattern, line)
            if runtimes_match:
                current_entry.runtimes = ast.literal_eval(runtimes_match.group(1))
                continue

            # 匹配运行时间统计信息
            runtime_stats_match = re.search(runtime_stats_pattern, line)
            if runtime_stats_match:
                current_entry.runtime_stats = ast.literal_eval(runtime_stats_match.group(1))
                continue

            # 匹配求解器时间列表
            solver_times_match = re.search(solver_times_pattern, line)
            if solver_times_match:
                current_entry.solver_times = ast.literal_eval(solver_times_match.group(1))
                continue

            # 匹配求解器时间统计信息
            solver_time_stats_match = re.search(solver_time_stats_pattern, line)
            if solver_time_stats_match:
                current_entry.solver_time_stats = ast.literal_eval(solver_time_stats_match.group(1))
                continue

            # 匹配求解器调用次数
            total_solver_calls_match = re.search(total_solver_calls_pattern, line)
            if total_solver_calls_match:
                current_entry.total_solver_calls = int(total_solver_calls_match.group(1))
                continue

            # 匹配unsat core cache命中次数
            unsat_core_hit_cnt_match = re.search(unsat_core_hit_cnt_pattern, line)
            if unsat_core_hit_cnt_match:
                unsat_core_hit_cnt = int(unsat_core_hit_cnt_match.group(1))
                total_hit_cnt += unsat_core_hit_cnt
            
            # 匹配unsat core cache未命中次数
            unsat_core_miss_cnt_match = re.search(unsat_core_miss_cnt_pattern, line)
            if unsat_core_miss_cnt_match:
                unsat_core_miss_cnt = int(unsat_core_miss_cnt_match.group(1))
                total_miss_cnt += unsat_core_miss_cnt

    print(f"Total unsat core cache hit cnt: {total_hit_cnt}")
    print(f"Total unsat core cache miss cnt: {total_miss_cnt}")

    # 添加最后一个条目
    if current_entry:
        results.append(current_entry)

    return results

def compare_results(res1: list[LogEntry], res2: list[LogEntry]):
    print(len(res1), len(res2))
    assert len(res1) == len(res2) and "log results not aligned"
    res1 = sorted(res1, key=lambda x: x.function_name)
    res2 = sorted(res2, key=lambda x: x.function_name)
    error_case_cnt, timeout_case_cnt = 0, 0
    better_cnt, worse_cnt = 0, 0
    runtime_speedup, solvertime_speedup = [], []
    for entry1, entry2 in zip(res1, res2):
        assert entry1.function_name == entry2.function_name and "log results not aligned"
        
        hasError = entry1.counts['ERROR'] > 0 or entry2.counts['ERROR'] > 0
        hasTimeout = entry1.counts['TIMEOUT'] > 0 or entry2.counts['TIMEOUT'] > 0
        error_case_cnt += hasError
        timeout_case_cnt += hasTimeout
        if hasError or hasTimeout: continue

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

def save_to_excel(log_entries: list[LogEntry], name: str, excel_path: str = "runtime_details.xlsx"):
    # 读取现有 Excel 或创建新 DataFrame
    if os.path.exists(excel_path):
        df = pd.read_excel(excel_path, index_col=0)
    else:
        df = pd.DataFrame()

    def val(x: LogEntry):
        if x.counts.get('ERROR', 0) > 0:
            return "ERROR"
        if x.counts.get('TIMEOUT', 0) > 0:
            return "TIMEOUT"
        return sum(x.runtimes)
    # 提取数据
    new_data = {entry.function_name: val(entry) for entry in log_entries}

    # 处理 DataFrame
    new_column = pd.Series(new_data, name=name)

    if name in df.columns:
        df[name] = new_column
    else:
        df = df.join(new_column, how="outer")

    # 保存到 Excel
    df.to_excel(excel_path)

if __name__ == "__main__":
    res_none = parse_log_file("experiment/clean-60s-none/overall.log")
    res_tc = parse_log_file("experiment/clean-60s-tc/overall.log")
    res_rc = parse_log_file("experiment/clean-60s-rc/overall.log")
    res_uc = parse_log_file("experiment/clean-60s-uc-cacheSimplify/overall.log")
    res_tc_rc = parse_log_file("experiment/clean-60s-tc-rc/overall.log")


    save_to_excel(res_none, "clean-60s-none")
    save_to_excel(res_tc, "clean-60s-tc")
    save_to_excel(res_rc, "clean-60s-rc")
    save_to_excel(res_uc, "clean-60s-uc-cacheSimplify")
    save_to_excel(res_tc_rc, "clean-60s-tc-rc")

    # compare_results(res_none, res_tc)