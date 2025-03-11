import re
import os
import ast
import pandas as pd
from dataclasses import dataclass, field
from contextlib import suppress

@dataclass
class LogEntry:
    function_name: str
    counts: dict = field(default_factory=dict)
    runtimes: list = field(default_factory=list)
    runtime_stats: dict = field(default_factory=dict)
    solver_times: list = field(default_factory=list)
    solver_time_stats: dict = field(default_factory=dict)
    total_solver_calls: int = 0
    trivial_cache_hit_cnt: int = 0
    trivial_cache_miss_cnt: int = 0
    redundant_cache_hit_cnt: int = 0
    redundant_cache_miss_cnt: int = 0
    unsat_core_cache_hit_cnt: int = 0
    unsat_core_cache_miss_cnt: int = 0
    pathReg_cache_hit_cnt: int = 0
    pathReg_cache_miss_cnt: int = 0
    pathMem_cache_hit_cnt: int = 0
    pathMem_cache_miss_cnt: int = 0
    ruc_hit_cnt: int = 0
    ruc_miss_cnt: int = 0
    Non_equivalence_pairs: set = field(default_factory=set)
    Timeout_pairs: set = field(default_factory=set)
    cache_hit_rate: dict = field(default_factory=dict)

def parse_log_file(file_path: str) -> list[LogEntry]:
    results, current_entry = [], None

    stats_patterns = {
        "counts": (r"Counts: ({.*?})", dict),
        "runtimes": (r"Runtimes: (\[.*?\])", list),
        "runtime_stats": (r"Runtime Stats: ({.*?})", dict),
        "solver_times": (r"Solver times: (\[.*?\])", list),
        "solver_time_stats": (r"Solver time Stats: ({.*?})", dict),
        "total_solver_calls": (r"Total solver calls: (\d+)", int),
        "trivial_cache_hit_cnt": (r"trivial Cache hit cnt: (\d+)", int),
        "trivial_cache_miss_cnt": (r"trivial Cache miss cnt: (\d+)", int),
        "redundant_cache_hit_cnt": (r"redundant Cache hit cnt: (\d+)", int),
        "redundant_cache_miss_cnt": (r"redundant Cache miss cnt: (\d+)", int),
        "pathReg_cache_hit_cnt": (r"pathReg Cache hit cnt: (\d+)", int),
        "pathReg_cache_miss_cnt": (r"pathReg Cache miss cnt: (\d+)", int),
        "pathMem_cache_hit_cnt": (r"pathMem Cache hit cnt: (\d+)", int),
        "pathMem_cache_miss_cnt": (r"pathMem Cache miss cnt: (\d+)", int),
        "unsat_core_cache_hit_cnt": (r"unsatCore Cache hit cnt: (\d+)", int),
        "unsat_core_cache_miss_cnt": (r"unsatCore Cache miss cnt: (\d+)", int),
        "ruc_hit_cnt": (r"RUC Cache hit cnt: (\d+)", int),
        "ruc_miss_cnt": (r"RUC Cache miss cnt: (\d+)", int),
    }

    with open(file_path, 'r') as f:
        for line in f:
            if match := re.search(r"INFO - Checking function (\w+)", line):
                if current_entry:
                    results.append(current_entry)
                func_name = "nan_" if match.group(1) == "nan" else match.group(1)
                current_entry = LogEntry(func_name)
                continue

            if match := re.search(r"WARNING - Non-equivalence detected between (\w+) and (\w+)", line):
                current_entry.Non_equivalence_pairs.add((match.group(1), match.group(2)))

            if match := re.search(r"WARNING - Timeout when comparing (\w+) and (\w+)", line):
                current_entry.Timeout_pairs.add((match.group(1), match.group(2)))

            for attr, (pattern, cast) in stats_patterns.items():
                if match := re.search(pattern, line):
                    value = match.group(1)
                    if cast is int:
                        setattr(current_entry, attr, int(value))
                    else:
                        with suppress(ValueError, SyntaxError):
                            setattr(current_entry, attr, ast.literal_eval(value))
                    break  # 匹配成功后跳过剩余匹配，提高效率

    if current_entry:
        results.append(current_entry)

    return results

def runtime_val(x: LogEntry):
        if x.counts.get('ERROR', 0) > 0:
            return "ERROR"
        if x.counts.get('TIMEOUT', 0) > 0:
            return "TIMEOUT"
        return sum(x.runtimes)

def save_to_excel(log_entries: list, name: str, val = runtime_val, excel_path: str = "runtime_details.xlsx", sheet_name: str = "Sheet1"):
    # 读取现有 Excel（如果文件存在）
    file_exists = os.path.exists(excel_path)
    if file_exists:
        with pd.ExcelWriter(excel_path, mode="a", if_sheet_exists="overlay", engine="openpyxl") as writer:
            try:
                df = pd.read_excel(excel_path, sheet_name=sheet_name, index_col=0)
            except ValueError:  # 如果 sheet 不存在
                df = pd.DataFrame()
    else:
        df = pd.DataFrame()
    
    # 提取数据
    new_data = {entry.function_name: val(entry) for entry in log_entries}
    if val == runtime_val:
        total = 0
        for entry in log_entries:
            total += sum(entry.runtimes)
            total += entry.counts.get('TIMEOUT', 0) * 60
        new_data.update({"Total": total})
    new_column = pd.Series(new_data, name=name)

    # 处理 DataFrame
    if name in df.columns:
        df[name] = new_column
    else:
        df = df.join(new_column, how="outer")

    # 使用 ExcelWriter 写入指定 sheet
    if file_exists:
        with pd.ExcelWriter(excel_path, mode="a", if_sheet_exists="overlay", engine="openpyxl") as writer:
            df.to_excel(writer, sheet_name=sheet_name)
    else:
        df.to_excel(excel_path, sheet_name=sheet_name)

def check_consistency(res1: list[LogEntry], res2: list[LogEntry]) -> bool:
    if len(res1) != len(res2):
        return False

    res1.sort(key=lambda x: x.function_name)
    res2.sort(key=lambda x: x.function_name)

    for entry1, entry2 in zip(res1, res2):
        if entry1.function_name != entry2.function_name:
            return False
        for p1 in entry1.Non_equivalence_pairs:
            if p1 not in entry2.Non_equivalence_pairs and p1 not in entry2.Timeout_pairs:
                print(f"Non-equivalence pair {p1} not found in {entry2.function_name}")
                return False
        for p2 in entry2.Non_equivalence_pairs:
            if p2 not in entry1.Non_equivalence_pairs and p2 not in entry1.Timeout_pairs:
                print(f"Non-equivalence pair {p2} not found in {entry1.function_name}")
                return False
    return True

def get_cache_hit_rate(log_entries: list[LogEntry], cache_name: str):
    for item in log_entries:
        hit_rate = dict()
        if "tc" in cache_name and item.trivial_cache_hit_cnt + item.trivial_cache_miss_cnt > 0:
            hit_rate["tc"] = item.trivial_cache_hit_cnt / (item.trivial_cache_hit_cnt + item.trivial_cache_miss_cnt)
        else:
            hit_rate["tc"] = -1
    
        if "rc" in cache_name and item.redundant_cache_hit_cnt + item.redundant_cache_miss_cnt > 0:
            hit_rate["rc"] = item.redundant_cache_hit_cnt / (item.redundant_cache_hit_cnt + item.redundant_cache_miss_cnt)
        else:
            hit_rate["rc"] = -1
    
        if "pc" in cache_name:
            if item.pathReg_cache_hit_cnt + item.pathReg_cache_miss_cnt > 0:
                hit_rate["pc_reg"] = item.pathReg_cache_hit_cnt / (item.pathReg_cache_hit_cnt + item.pathReg_cache_miss_cnt)
            else:
                hit_rate["pc_reg"] = -1
            if item.pathMem_cache_hit_cnt + item.pathMem_cache_miss_cnt > 0:
                hit_rate["pc_mem"] = item.pathMem_cache_hit_cnt / (item.pathMem_cache_hit_cnt + item.pathMem_cache_miss_cnt)
            else:
                hit_rate["pc_mem"] = -1
        
        if "uc" in cache_name and item.unsat_core_cache_hit_cnt + item.unsat_core_cache_miss_cnt > 0:
            hit_rate["uc"] = item.unsat_core_cache_hit_cnt / (item.unsat_core_cache_hit_cnt + item.unsat_core_cache_miss_cnt)
        else:
            hit_rate["uc"] = -1
        
        if "ruc" in cache_name and item.ruc_hit_cnt + item.ruc_miss_cnt > 0:
            hit_rate["ruc"] = item.ruc_hit_cnt / (item.ruc_hit_cnt + item.ruc_miss_cnt)
        else:
            hit_rate["ruc"] = -1
        item.cache_hit_rate = hit_rate

def handle_ds():
    rc = parse_log_file("experiment/clean-60s-rc-ds/overall.log")
    rc_tc = parse_log_file("experiment/clean-60s-rc-tc-ds/overall.log")
    rc_tc_pc = parse_log_file("experiment/clean-60s-rc-tc-pc-ds/overall.log")
    rc_tc_pc_ruc = parse_log_file("experiment/clean-60s-rc-tc-pc-ruc-ds/overall.log")
    rc_tc_pc_uc_ruc = parse_log_file("experiment/clean-60s-rc-tc-pc-uc-ruc-ds/overall.log")
    rc_tc_pc_uc = parse_log_file("experiment/clean-60s-rc-tc-pc-uc-ds/overall.log")

    assert check_consistency(rc, rc_tc)
    assert check_consistency(rc, rc_tc_pc)
    assert check_consistency(rc, rc_tc_pc_ruc)
    assert check_consistency(rc, rc_tc_pc_uc_ruc)
    assert check_consistency(rc, rc_tc_pc_uc)

    save_to_excel(rc, "rc", runtime_val, "runtime_details_ds.xlsx")
    save_to_excel(rc_tc, "rc_tc", runtime_val, "runtime_details_ds.xlsx")
    save_to_excel(rc_tc_pc, "rc_tc_pc", runtime_val, "runtime_details_ds.xlsx")
    save_to_excel(rc_tc_pc_ruc, "rc_tc_pc_ruc", runtime_val, "runtime_details_ds.xlsx")
    save_to_excel(rc_tc_pc_uc_ruc, "rc_tc_pc_uc_ruc", runtime_val, "runtime_details_ds.xlsx")
    save_to_excel(rc_tc_pc_uc, "rc_tc_pc_uc", runtime_val, "runtime_details_ds.xlsx")

def handle_log_save():
    v1 = parse_log_file("log-save/v1/overall.log")
    v2 = parse_log_file("log-save/v2/overall.log")
    v3 = parse_log_file("log-save/v3/overall.log")
    v4 = parse_log_file("log-save/v4/overall.log")
    assert check_consistency(v1, v2)
    assert check_consistency(v1, v3)
    assert check_consistency(v1, v4)

    rc_tc_pc_ruc_dsruc = parse_log_file("experiment/clean-60s-rc-tc-pc-ruc-dsruc/overall.log")
    assert check_consistency(v1, rc_tc_pc_ruc_dsruc)

    save_to_excel(v1, "v1", runtime_val, "runtime_details.xlsx")
    save_to_excel(v2, "v2", runtime_val, "runtime_details.xlsx")
    save_to_excel(v3, "v3", runtime_val, "runtime_details.xlsx")
    save_to_excel(v4, "v4", runtime_val, "runtime_details.xlsx")
    save_to_excel(rc_tc_pc_ruc_dsruc, "rc_tc_pc_ruc_dsruc", runtime_val, "runtime_details.xlsx")
if __name__ == "__main__":

    handle_ds()
    handle_log_save()