#!/usr/bin/env python3
import csv
import os
import subprocess
import json
import shutil
from pathlib import Path
from typing import List, Dict


class Verifier:
    def __init__(self):
        self.verifier_path = "./run_eq_check.sh"
        self.base_temp_dir = Path("/tmp/asm_verifier")

    def clean_directory(self, dir_path: Path):
        """确保目录存在且为空"""
        if dir_path.exists():
            shutil.rmtree(dir_path)
        dir_path.mkdir(parents=True, exist_ok=True)

    def run_verifier(self, target: Path, rewrite: Path, cex: Path) -> str:
        """执行验证命令并返回结果"""
        cmd = [
            self.verifier_path,
            "-f1", str(target),
            "-f2", str(rewrite),
            "-cp", str(cex)
        ]
        print(cmd)

        try:
            result = subprocess.run(
                cmd,
                check=True,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            )

            # 检查CEX文件是否存在且有效
            if cex.exists() and cex.stat().st_size > 0:
                try:
                    with open(cex, 'r') as f:
                        json.load(f)  # 验证JSON格式
                    return "inequivalence"
                except json.JSONDecodeError:
                    return "error: invalid cex.json"
            return "equal"

        except subprocess.TimeoutExpired:
            return "error: timeout"
        except subprocess.CalledProcessError as e:
            return f"error: {e.stderr.strip() or 'unknown error'}"
        except Exception as e:
            return f"error: {str(e)}"

    def process_row(self, row: Dict, case_id: int) -> Dict:
        """处理单行测试用例"""
        case_dir = self.base_temp_dir / f"case_{case_id}"
        self.clean_directory(case_dir)

        # 写入汇编文件
        target = case_dir / "target.s"
        rewrite = case_dir / "rewrite.s"
        cex = case_dir / "cex.json"

        try:
            with open(target, 'w') as f:
                f.write(row['original_asm'])
            with open(rewrite, 'w') as f:
                f.write(row['final_asm'])
        except Exception as e:
            return {
                'directory': row.get('directory', 'unknown'),
                'result': f"error: failed to write asm files ({str(e)})"
            }

        # 执行验证
        result = self.run_verifier(target, rewrite, cex)

        return {
            'directory': row.get('directory', 'unknown'),
            'case_id': case_id,
            'result': result,
            'temp_dir': str(case_dir)  # 保留临时目录路径用于调试
        }

    def process_csv(self, input_csv: str, output_csv: str = "results.csv"):
        """处理整个CSV文件"""
        results = []

        with open(input_csv, 'r') as f:
            reader = csv.DictReader(f)
            for i, row in enumerate(reader):
                print(f"Processing case {i}...")
                results.append(self.process_row(row, i))

        # 保存结果
        with open(output_csv, 'w', newline='') as f:
            writer = csv.DictWriter(f, fieldnames=['directory', 'case_id', 'result', 'temp_dir'])
            writer.writeheader()
            writer.writerows(results)

        # 打印摘要
        print("\nVerification Summary:")
        stats = {
            'equal': 0,
            'inequivalence': 0,
            'errors': 0
        }
        for r in results:
            if 'error' in r['result'].lower():
                stats['errors'] += 1
            elif r['result'] == 'equal':
                stats['equal'] += 1
            else:
                stats['inequivalence'] += 1

        print(f"Total cases: {len(results)}")
        print(f"Equal: {stats['equal']}")
        print(f"Inequivalent: {stats['inequivalence']}")
        print(f"Errors: {stats['errors']}")
        print(f"\nDetailed results saved to: {output_csv}")


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Assembly equivalence verifier")
    parser.add_argument("input_csv", help="Input CSV file path")
    parser.add_argument("-o", "--output", default="results.csv", help="Output CSV file path")
    args = parser.parse_args()

    verifier = Verifier()
    verifier.process_csv(args.input_csv, args.output)