from typing import Tuple
import re
import sys
import subprocess

def run_objdump(cmd: list, elf_path: str) -> str:
    """运行 objdump 命令并返回输出"""
    result = subprocess.run(cmd + [elf_path], check=True, stdout=subprocess.PIPE, text=True)
    return result.stdout

def parse_text_segment_info(objdump_x_output: str) -> Tuple[int, int, int]:
    """
    提取 .text 段的虚拟地址 (VMA)、文件偏移、大小
    返回值：(vma, file_offset, size)
    """
    # 支持 .text 及 .text.* 段，合并所有 .text* 段
    # 0 .text.funcname  00000074  0000000000040000  ...  00010000
    section_re = re.compile(
        r"\s*\.text[.\w]*\s+([0-9a-fA-F]+)\s+([0-9a-fA-F]+)\s+[0-9a-fA-F]+\s+([0-9a-fA-F]+)"
    )
    vma_list = []
    offset_list = []
    size_list = []
    for line in objdump_x_output.splitlines():
        match = section_re.search(line)
        if match:
            size_hex, vma_hex, offset_hex = match.groups()
            vma_list.append(int(vma_hex, 16))
            offset_list.append(int(offset_hex, 16))
            size_list.append(int(size_hex, 16))
    if vma_list and offset_list and size_list:
        # 返回最小vma、最小offset、所有size之和
        return min(vma_list), min(offset_list), sum(size_list)
    raise ValueError("未能解析 .text* 段信息")

def parse_start_address(objdump_x_output: str) -> int:
    """
    提取 ELF 文件的入口地址（start address）
    """
    match = re.search(r"start address\s+0x([0-9a-fA-F]+)", objdump_x_output)
    if not match:
        raise ValueError("未找到入口地址")
    return int(match.group(1), 16)

def extract_text_bytes(elf_path: str, offset: int, size: int) -> bytes:
    """
    从 ELF 文件中提取指定偏移和长度的字节数据
    """
    with open(elf_path, "rb") as f:
        f.seek(offset)
        return f.read(size)

def elfFile2Byte(elf_path: str) -> Tuple[bytes, int, int]:
    """
    给定 ELF 文件路径，返回：
        - .text 段的机器码
        - .text 段起始虚拟地址（VMA）
        - 程序入口地址
    """
    objdump_x = run_objdump(["aarch64-linux-gnu-objdump", "-x"], elf_path)
    text_vma, file_offset, size = parse_text_segment_info(objdump_x)
    entry_addr = parse_start_address(objdump_x)
    text_bytes = extract_text_bytes(elf_path, file_offset, size)

    return text_bytes, text_vma, entry_addr