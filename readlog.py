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

def save_to_excel(log_entries: list, name: str, excel_path: str = "runtime_details.xlsx", sheet_name: str = "Sheet1"):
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

    def val(x: LogEntry):
        if x.counts.get('ERROR', 0) > 0:
            return "ERROR"
        if x.counts.get('TIMEOUT', 0) > 0:
            return "TIMEOUT"
        return sum(x.runtimes)
    
    # 提取数据
    new_data = {entry.function_name: val(entry) for entry in log_entries}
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

def show_cache_hit_rate(log_entries: list[LogEntry], cache_name: str):
    for item in log_entries:
        hit_rate = dict()
        if "tc" in cache_name and item.trivial_cache_hit_cnt + item.trivial_cache_miss_cnt > 0:
            hit_rate["tc"] = item.trivial_cache_hit_cnt / (item.trivial_cache_hit_cnt + item.trivial_cache_miss_cnt)
    
        if "rc" in cache_name and item.redundant_cache_hit_cnt + item.redundant_cache_miss_cnt > 0:
            hit_rate["rc"] = item.redundant_cache_hit_cnt / (item.redundant_cache_hit_cnt + item.redundant_cache_miss_cnt)
    
        if "pc" in cache_name:
            if item.pathReg_cache_hit_cnt + item.pathReg_cache_miss_cnt > 0:
                hit_rate["pc_reg"] = item.pathReg_cache_hit_cnt / (item.pathReg_cache_hit_cnt + item.pathReg_cache_miss_cnt)
            if item.pathMem_cache_hit_cnt + item.pathMem_cache_miss_cnt > 0:
                hit_rate["pc_mem"] = item.pathMem_cache_hit_cnt / (item.pathMem_cache_hit_cnt + item.pathMem_cache_miss_cnt)
        
        if "uc" in cache_name and item.unsat_core_cache_hit_cnt + item.unsat_core_cache_miss_cnt > 0:
            hit_rate["uc"] = item.unsat_core_cache_hit_cnt / (item.unsat_core_cache_hit_cnt + item.unsat_core_cache_miss_cnt)
        
        if "ruc" in cache_name and item.ruc_hit_cnt + item.ruc_miss_cnt > 0:
            hit_rate["ruc"] = item.ruc_hit_cnt / (item.ruc_hit_cnt + item.ruc_miss_cnt)
        print(f"{item.function_name}: {hit_rate}")

if __name__ == "__main__":
    # res_none = parse_log_file("experiment/clean-60s-none-v1/overall.log")
    # res_none_qfabv = parse_log_file("experiment/clean-60s-none_qfabv/overall.log")
    # res_tc = parse_log_file("experiment/clean-60s-tc-v1/overall.log")
    # res_rc = parse_log_file("experiment/clean-60s-rc/overall.log")
    # # res_pc = parse_log_file("experiment/clean-60s-pc-v1/overall.log")
    # res_uc_0 = parse_log_file("experiment/clean-60s-uc_0-v1/overall.log")
    # res_uc_1 = parse_log_file("experiment/clean-60s-uc_1-v1/overall.log")
    # res_uc_2 = parse_log_file("experiment/clean-60s-uc_2-v1/overall.log")
    # res_uc_qfabv = parse_log_file("experiment/clean-60s-uc_qfabv/overall.log")

    # assert check_consistency(res_none, res_tc)
    # assert check_consistency(res_none, res_rc)
    # # assert check_consistency(res_none, res_pc)
    # assert check_consistency(res_none, res_uc_0)
    # assert check_consistency(res_none, res_uc_1)
    # assert check_consistency(res_none, res_uc_2)

    # save_to_excel(res_none, "clean-60s-none")
    # save_to_excel(res_tc, "clean-60s-tc")
    # save_to_excel(res_rc, "clean-60s-rc")
    # # save_to_excel(res_pc, "clean-60s-pc")
    # save_to_excel(res_uc_0, "clean-60s-uc-0")
    # save_to_excel(res_uc_1, "clean-60s-uc-1")
    # save_to_excel(res_uc_2, "clean-60s-uc-2")
    # save_to_excel(res_none_qfabv, "clean-60s-none_qfabv", sheet_name="QF_ABV")
    # save_to_excel(res_uc_qfabv, "clean-60s-uc_qfabv", sheet_name="QF_ABV")

    v0 = parse_log_file("experiment/clean-60s-rc/overall.log")
    v1 = parse_log_file("experiment/clean-60s-rc-tc/overall.log")
    v2 = parse_log_file("experiment/clean-60s-rc-tc-pc/overall.log")
    v3 = parse_log_file("experiment/clean-60s-rc-tc-pc-uc/overall.log")
    v3_split = parse_log_file("experiment/clean-60s-rc-tc-pc-uc-split/overall.log")
    tc_pc_uc_split = parse_log_file("experiment/clean-60s-tc-pc-uc-split/overall.log")
    tc_pc_uc = parse_log_file("experiment/clean-60s-tc-pc-uc/overall.log")
    rc_tc_pc_ruc = parse_log_file("experiment/clean-60s-rc-tc-pc-ruc/overall.log")
    assert check_consistency(v0, v1)
    assert check_consistency(v0, v2)
    assert check_consistency(v0, v3)
    assert check_consistency(v0, v3_split)
    assert check_consistency(v0, tc_pc_uc_split)
    assert check_consistency(v0, tc_pc_uc)
    assert check_consistency(v0, rc_tc_pc_ruc)
    
    save_to_excel(v0, "v0", sheet_name="sheet3")
    save_to_excel(v1, "v1", sheet_name="sheet3")
    save_to_excel(v2, "v2", sheet_name="sheet3")
    save_to_excel(v3, "v3", sheet_name="sheet3")
    save_to_excel(v3_split, "v3_split", sheet_name="sheet3")
    save_to_excel(tc_pc_uc_split, "tc_pc_uc_split", sheet_name="sheet3")
    save_to_excel(tc_pc_uc, "tc_pc_uc", sheet_name="sheet3")
    save_to_excel(rc_tc_pc_ruc, "rc_tc_pc_ruc", sheet_name="sheet3")

    # show_cache_hit_rate(v3_split, "rc tc pc uc ")
    show_cache_hit_rate(rc_tc_pc_ruc, "tc pc uc ruc")

