from typing import Tuple
import lief

def elfFile2Byte(elf_path: str) -> Tuple[bytes, int, int]:
    """
    给定 ELF 文件路径，返回：
        - .text 段的机器码 (或回退到第一个可执行 PT_LOAD segment 的全部代码)
        - .text 段起始虚拟地址（VMA）
        - 程序入口地址 (ELF entrypoint)

    动态定位逻辑：
        1. 优先查找名为 '.text' 的节 (section)。
        2. 若缺失（如被 strip 且节表裁剪），则回退到具有可执行权限的 PT_LOAD 段（program header）。
        3. 如果存在多个可执行段，选取虚拟地址最小的那个，并只返回该段内容（常见情况下只有一个）。

    返回的 code bytes 是原始机器码的连续字节序列；不存在对齐填充或空洞重建。如果需要合并多个分离可执行段，可在上层实现。 
    """

    try:
        binary = lief.parse(elf_path)
    except Exception as e:
        raise RuntimeError(f"无法解析 ELF 文件: {elf_path}: {e}") from e

    if binary is None:
        raise RuntimeError(f"lief.parse 返回空对象，无法解析: {elf_path}")

    entry = binary.entrypoint

    # 1. 收集所有 .text* 相关的节（包含 .text 以及 .text.<func> 形式）
    text_like_sections = [
        s for s in binary.sections
        if s.name and (s.name == '.text' or s.name.startswith('.text.')) and s.size > 0
    ]

    if text_like_sections:
        # 按虚拟地址排序
        text_like_sections.sort(key=lambda s: s.virtual_address)
        start_vma = text_like_sections[0].virtual_address
        end_vma = max(s.virtual_address + s.size for s in text_like_sections)
        total_size = end_vma - start_vma

        # 初始化为 0 填充，保持地址连续性，便于后续基于 (base + offset) 索引
        assembled = bytearray(total_size)
        for sec in text_like_sections:
            sec_start_off = sec.virtual_address - start_vma
            content = bytes(sec.content)  # List[int] -> bytes
            assembled[sec_start_off:sec_start_off + len(content)] = content

        return bytes(assembled), start_vma, entry

    # 2. 回退：选择第一个(地址最小的) 可执行 PT_LOAD segment
    exec_segments = [
        seg for seg in binary.segments
        if seg.type == lief.ELF.SEGMENT_TYPES.LOAD and seg.has(lief.ELF.SEGMENT_FLAGS.X)
    ]

    if not exec_segments:
        raise RuntimeError("未找到 .text 节且不存在可执行 PT_LOAD 段，无法提取代码")

    exec_segments.sort(key=lambda s: s.virtual_address)
    seg = exec_segments[0]

    vma = seg.virtual_address
    size = seg.virtual_size or seg.physical_size
    if size == 0:
        raise RuntimeError("可执行段大小为 0，无法提取代码")

    try:
        content_list = binary.get_content_from_virtual_address(vma, size)
    except Exception as e:
        raise RuntimeError(
            f"无法从可执行段虚拟地址 0x{vma:x} 读取长度 0x{size:x} 的内容: {e}"
        ) from e

    code_bytes = bytes(content_list)
    if len(code_bytes) != size:
        # 不中断执行，但给出提示性异常（选择抛出或改为日志，如需放宽可在上层捕获）
        raise RuntimeError(
            f"读取字节数 ({len(code_bytes)}) 与段大小 ({size}) 不一致，可能存在未映射的空洞或被裁剪的文件"
        )

    return code_bytes, vma, entry
    
    