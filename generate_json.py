import os
import json
from pathlib import Path

def process_directory(base_dir, cases_dir="cases"):
    # 确保cases目录存在
    os.makedirs(cases_dir, exist_ok=True)

    # 遍历 base_dir 下的所有子目录
    for subdir in os.listdir(base_dir):
        subdir_path = os.path.join(base_dir, subdir)

        # 确保是目录
        if not os.path.isdir(subdir_path):
            continue

        # 构造 .s 文件和 .json 文件路径
        s_file = f"{subdir}.s"
        s_path = os.path.join(subdir_path, s_file)
        json_file = f"{subdir}.json"
        json_path = os.path.join(cases_dir, json_file)

        # 检查 JSON 文件是否已存在
        if os.path.exists(json_path):
            print(f"Info: {json_path} already exists, skipping {subdir}")
            continue

        # 检查 .s 文件是否存在
        if not os.path.exists(s_path):
            print(f"Warning: {s_path} does not exist, skipping {subdir}")
            continue

        # 检查是否存在 need.spec
        spec_path = os.path.join(subdir_path, "need.spec")
        spec_arg = f"-sp {spec_path}" if os.path.exists(spec_path) else ""

        try:
            # 第一次执行命令（不带-n）
            base_cmd = f"./run_tc_gen.sh -f {s_path} -cp {json_path}"
            if spec_arg:
                base_cmd += f" {spec_arg}"
            print(f"Executing: {base_cmd}")
            os.system(base_cmd)

            # 读取 json 文件检查 item 数量
            if not os.path.exists(json_path):
                print(f"Warning: {json_path} not created after first run, skipping {subdir}")
                continue

            with open(json_path, 'r') as f:
                data = json.load(f)

            item_count = len(data)

            if item_count == 0:
                print(f"Info: {json_path} has 0 items after first run, skipping further processing for {subdir}")
                continue

            # 计算 n 的值并执行带-n的命令
            n_value = 10000 // item_count
            n_cmd = f"./run_tc_gen.sh -f {s_path} -cp {json_path} -n {n_value}"
            if spec_arg:
                n_cmd += f" {spec_arg}"
            print(f"Executing: {n_cmd}")
            os.system(n_cmd)

        except json.JSONDecodeError:
            print(f"Error: Failed to parse {json_path}, skipping {subdir}")
        except Exception as e:
            print(f"Error processing {subdir}: {str(e)}")

if __name__ == "__main__":
    base_directory = "/home/ubuntu/lsy_workspace/t-superoptimizer/asm/newlib"
    if not os.path.isdir(base_directory):
        print(f"Error: {base_directory} is not a valid directory")
    else:
        process_directory(base_directory)
