import re
import os
import ast
import pandas as pd
from dataclasses import dataclass, field
from contextlib import suppress
from pathlib import Path

@dataclass
class LogEntry:
    function_name: str
    counts: dict = field(default_factory=dict)
    runtimes: list = field(default_factory=list)
    runtime_stats: dict = field(default_factory=dict)
    solver_times: list = field(default_factory=list)
    solver_time_stats: dict = field(default_factory=dict)
    total_solver_calls: int = 0
    simp_times: list = field(default_factory=list)
    simp_time_stats: dict = field(default_factory=dict)
    total_simp_calls: int = 0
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
    Error_pairs: set = field(default_factory=set)
    cache_hit_rate: dict = field(default_factory=dict)

def parse_log_file(file_dir: str) -> list[LogEntry]:
    results, current_entry = [], None

    stats_patterns = {
        "counts": (r"Counts: ({.*?})", dict),
        "runtimes": (r"Runtimes: (\[.*?\])", list),
        "runtime_stats": (r"Runtime Stats: ({.*?})", dict),
        "solver_times": (r"Solver times: (\[.*?\])", list),
        "solver_time_stats": (r"Solver time Stats: ({.*?})", dict),
        "total_solver_calls": (r"Total solver calls: (\d+)", int),
        "simp_times": (r"Simp times: (\[.*?\])", list),
        "simp_time_stats": (r"Simp time Stats: ({.*?})", dict),
        "total_simp_calls": (r"Total simp calls: (\d+)", int)
    }
    cache_patterns = {
        "trivial_cache_hit_cnt": (r"Trivial cache hit : (\d+)", int),
        "trivial_cache_miss_cnt": (r"Trivial cache miss: (\d+)", int),
        "redundant_cache_hit_cnt": (r"Redundant cache hit : (\d+)", int),
        "redundant_cache_miss_cnt": (r"Redundant cache miss: (\d+)", int),
        "pathReg_cache_hit_cnt": (r"PathReg cache hit : (\d+)", int),
        "pathReg_cache_miss_cnt": (r"PathReg cache miss: (\d+)", int),
        "pathMem_cache_hit_cnt": (r"PathMem cache hit : (\d+)", int),
        "pathMem_cache_miss_cnt": (r"PathMem cache miss: (\d+)", int),
        "unsat_core_cache_hit_cnt": (r"Unsat core cache hit : (\d+)", int),
        "unsat_core_cache_miss_cnt": (r"Unsat core cache miss: (\d+)", int),
        "ruc_hit_cnt": (r"RUC cache hit : (\d+)", int),
        "ruc_miss_cnt": (r"RUC cache miss: (\d+)", int)
    }
    inequiv_pattern = re.compile(r"Comparing (.+) and (.+)\nResult: status=INEQUIV")
    timeout_pattern = re.compile(r"Comparing (.+) and (.+)\nResult: TIMEOUT: .+")
    error_pattern = re.compile(r"Comparing (.+) and (.+)\nResult: ERROR: .+")

    base_path = Path(file_dir)
    log_files = base_path.glob("*/engine.log")
    for log_file in log_files:
        with log_file.open("r", encoding="utf-8") as f:
            content = f.read()
            func_name = log_file.parent.name
            if func_name == "nan": func_name = "nan_"  # nan as name will cause bug
            current_entry = LogEntry(func_name)
            current_entry.Non_equivalence_pairs = set(inequiv_pattern.findall(content))
            current_entry.Timeout_pairs = set(timeout_pattern.findall(content))
            current_entry.Error_pairs = set(error_pattern.findall(content))
            for attr, (pattern, cast) in stats_patterns.items():
                if match := re.search(pattern, content):
                    value = match.group(1)
                    if cast is int:
                        setattr(current_entry, attr, int(value))
                    else:
                        with suppress(ValueError, SyntaxError):
                            setattr(current_entry, attr, ast.literal_eval(value))

            for attr, (pattern, cast) in cache_patterns.items():
                # Find all occurrences of the pattern
                matches = re.findall(pattern, content)
                if matches:  # If we found any matches
                    # Take the last match
                    value = matches[-1]
                    if cast is int:
                        setattr(current_entry, attr, int(value))
                    else:
                        with suppress(ValueError, SyntaxError):
                            setattr(current_entry, attr, ast.literal_eval(value))
            if current_entry:
                results.append(current_entry)

    return results

def runtime_val(x: LogEntry):
        if x.counts.get('ERROR', 0) > 0:
            return "ERROR"
        if x.counts.get('TIMEOUT', 0) > 0:
            return "TIMEOUT"
        return sum(x.runtimes)
def solver_time_val(x: LogEntry):
    if x.counts.get('ERROR', 0) > 0:
        return "ERROR"
    if x.counts.get('TIMEOUT', 0) > 0:
        return "TIMEOUT"
    return sum(x.solver_times)

def solver_calls_val(x: LogEntry):
    if x.counts.get('ERROR', 0) > 0:
        return "ERROR"
    if x.counts.get('TIMEOUT', 0) > 0:
        return "TIMEOUT"
    return x.total_solver_calls

def simp_time_val(x: LogEntry):
    if x.counts.get('ERROR', 0) > 0:
        return "ERROR"
    if x.counts.get('TIMEOUT', 0) > 0:
        return "TIMEOUT"
    return sum(x.simp_times)

def simp_calls_val(x: LogEntry):
    if x.counts.get('ERROR', 0) > 0:
        return "ERROR"
    if x.counts.get('TIMEOUT', 0) > 0:
        return "TIMEOUT"
    return x.total_simp_calls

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
        # new_data.update({"Total": total})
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
        if len(entry1.Error_pairs) or len(entry2.Error_pairs): continue
        if len(entry1.Timeout_pairs) or len(entry2.Timeout_pairs): continue
        for p1 in entry1.Non_equivalence_pairs:
            if p1 not in entry2.Non_equivalence_pairs:
                print(f"Non-equivalence pair {p1} not found in {entry2.function_name}")
                return False
        for p2 in entry2.Non_equivalence_pairs:
            if p2 not in entry1.Non_equivalence_pairs:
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

def path_pair_cache_hit_rate(x: LogEntry):
    if x.counts.get('ERROR', 0) > 0:
        return "ERROR"
    if x.counts.get('TIMEOUT', 0) > 0:
        return "TIMEOUT"
    hit = x.trivial_cache_hit_cnt + x.redundant_cache_hit_cnt
    miss = x.trivial_cache_miss_cnt + x.redundant_cache_miss_cnt
    if hit + miss == 0:
        return -1
    return hit / (hit + miss)

def path_cache_hit_rate(x: LogEntry):
    if x.counts.get('ERROR', 0) > 0:
        return "ERROR"
    if x.counts.get('TIMEOUT', 0) > 0:
        return "TIMEOUT"
    hit = x.pathMem_cache_hit_cnt + x.pathReg_cache_hit_cnt
    miss = x.pathMem_cache_miss_cnt + x.pathReg_cache_miss_cnt
    if hit + miss == 0:
        return -1
    return hit / (hit + miss)

def unsat_core_cache_hit_rate(x: LogEntry):
    if x.counts.get('ERROR', 0) > 0:
        return "ERROR"
    if x.counts.get('TIMEOUT', 0) > 0:
        return "TIMEOUT"
    hit = x.ruc_hit_cnt
    miss = x.ruc_miss_cnt
    if hit + miss == 0:
        return -1
    return hit / (hit + miss)