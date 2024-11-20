# just strip notes and labels
# future -- maybe use disassemb?
import re
from typing import Tuple

PRINT_DISASM = True

def toLittleEndian(byteStr: str) -> str:
    ret = ""
    for i in range(0, len(byteStr), 8):
        for j in range(6, -1, -2):
            ret += byteStr[i + j: i + j + 2]
    return ret

def preprocessText(assembly_code: str, labels=False, comments=True, globl=True, entry=False):
    # Regular expression pattern to match labels and comments
    # pattern = r'^\s*([^\s:]+):|(?<!\S)//.*$'
    # pattern = r'^\s*([^\s:]+):|(?<!\S);.*$'
    if labels and comments:
        pattern = r'^\s*([^\s:]+):|(?<!\S);.*$'
    else:
        pattern = r'(?<!\S);.*$'
    
    # Substituting labels and comments with empty string
    stripped_code = re.sub(pattern, '', assembly_code, flags=re.MULTILINE)
    # add .text and main:
    if entry:
        def find_and_add(text: str):
            nonlocal stripped_code
            if stripped_code.find(text) == -1:
                stripped_code = f'{text}\n' + stripped_code
        find_and_add('main:')
        find_and_add('.globl main')
        find_and_add('.text')

    # For global params
    lines = stripped_code.splitlines()
    
    # 过滤掉包含 '.globl' 或 '.data' 的行
    if globl:
        lines = [line for line in lines if not ('.globl' in line or '.data' in line)]

    
    # 将过滤后的行重新拼接为字符串
    result_string = '\n'.join(lines)
    return result_string

def parseLLVMObjDump2AsmByte(objDumpStr: str, printDisAsm=False):
    # instruction_pattern = re.compile(r'^\s+[0-9a-f]+:\s+([0-9a-f ]+)\s+\w+.*$')
    # instruction_pattern = re.compile(r'^\s+[0-9a-f]+:\s+((?:[0-9a-f]{2}\s+)+)\w+.*$')
    # instruction_pattern = re.compile(r'^\s+[0-9a-f]+:\s+([0-9a-f]{8})\s+\w+.*$')
    instruction_pattern = re.compile(r'^\s+[0-9a-f]+:\s+([0-9a-f]{8})\s+(.*)$', re.MULTILINE)
    # 提取指令字节码
    instructions = []
    # print(objDumpStr)
    for line in objDumpStr.split('\n'):
        match = instruction_pattern.match(line)
        if match:
            instructions.append(match.group(1).replace(' ', ''))
            # if PRINT_DISASM:
            #     byte = toLittleEndian(match.group(1))
            #     byte = '\\x' + '\\x'.join(byte[i:i+2] for i in range(0, len(byte), 2))
            #     disassembly = re.sub(r'\s+', ' ', match.group(2)).strip()
            #     print(f"(b'{byte}', '{disassembly}'),")

    # 拼接指令字节码
    bytecode = ''.join(instructions)
    # 注意到llvm-objdump-15是解析为了大端字节序(而我们想要小端)，所以要调换下
    return toLittleEndian(bytecode)

def parseProgramObjDump2AsmByte(objDumpStr: str) -> Tuple[str, int]:
    # 定义用于匹配 main 标签地址和字节码的正则表达式
    address_pattern = re.compile(r'^([0-9a-f]+)\s+<main>:', re.MULTILINE)
    libc_csu_init_pattern = re.compile(r'^([0-9a-f]+)\s+<__libc_csu_init>:', re.MULTILINE)
    instruction_pattern = re.compile(r'^\s+[0-9a-f]+:\s+([0-9a-f]{8})\s+(.*)$')
    fini_section_pattern = re.compile(r'^Disassembly of section .fini:', re.MULTILINE)
    # 提取 main 标签的地址
    main_address_match = address_pattern.search(objDumpStr)
    main_address = int(main_address_match.group(1), base=16) if main_address_match else None
    # 初始化指令列表p
    instructions = []
    # 标记是否开始提取字节码
    start_extracting = False
    # 按行遍历代码
    for line in objDumpStr.splitlines():
        # 如果匹配到 main 标签，开始提取字节码
        if address_pattern.match(line):
            start_extracting = True
            continue
        # 如果匹配到 section .fini，停止提取
        if fini_section_pattern.match(line) or libc_csu_init_pattern.match(line):
            break
        # 如果已经开始提取字节码，匹配每行的字节码
        if start_extracting:
            instruction_match = instruction_pattern.match(line)
            if instruction_match:
                instructions.append(instruction_match.group(1))
    # 拼接指令字节码
    bytecode = ''.join(instructions)
    # 注意到objdump是解析为了大端字节序(而我们想要小端)，所以要调换下
    return toLittleEndian(bytecode), main_address

if __name__ == "__main__":
    # Example AArch64 assembly code with labels and comments
    # assembly_code = """
    # main:
    #     // Load values into registers
    #     ldr x0, =0x100 // Load address
    #     ldr x1, =0x200 // Load value

    # loop:
    #     // Compare values
    #     cmp x0, x1

    #     // Branch based on comparison result
    #     b.eq exit // Branch if equal
    #     b loop // Branch back to loop

    # exit:
    #     // Exit the program
    #     mov x0, #0
    #     ret
    # """

#     assembly_code = '''
# p23:                                    ; @p23
#         ubfx    x9, x0, #1, #31
#         mov     w8, #858993459                  ; =0x33333333
#         and     w9, w9, #0x55555555
#         sub     w9, w0, w9
#         and     w10, w9, w8
#         and     w8, w8, w9, lsr #2
#         mov     w9, #252645135                  ; =0xf0f0f0f
#         add     w8, w8, w10
#         add     w8, w8, w8, lsr #4
#         and     x8, x8, x9
#         lsr     x9, x8, #8
#         add     w8, w9, w8
#         add     w8, w8, w8, lsr #16
#         and     x0, x8, #0x3f
#         ret
# '''

#     # Strip labels and comments from the assembly code
#     stripped_code = strip_labels_and_comments(assembly_code)
#     print(stripped_code)

    objDump = '''
tmpObj.o:       file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <p10>:
       0: 02 00 01 ca   eor     x2, x0, x1
       4: 00 00 01 8a   and     x0, x0, x1
       8: 5f 00 00 eb   cmp     x2, x0
       c: 02 00 01 8a   and     x2, x0, x1
      10: e0 87 9f 9a   cset    x0, ls
      14: c0 03 5f d6   ret
'''
    asmStr = '''
    eor     x2, x0, x1
    and     x0, x0, x1
    cmp     x2, x0
    and     x2, x0, x1
    cset    x0, ls
    ret
'''
    print(f"Testing parsing obj (for clang method): {objDump}")
    byteStr = parseLLVMObjDump2AsmByte(objDump)
    print(f"Convert to {byteStr}")
    print(f"Directly invoking asmtoStr: {asmStr}")
    from asm2byte import asmStr2Byte
    print(f"Result is {asmStr2Byte(asmStr, method='keystone')}")
