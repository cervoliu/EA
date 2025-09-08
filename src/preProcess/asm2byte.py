from __future__ import print_function

import os
import subprocess
import sys

from processUtils import preprocessText, parseLLVMObjDump2AsmByte, parseProgramObjDump2AsmByte
from typing import Tuple
from basicConfig import *

# input: asm str ; output: asm str represent in byte
def asmStr2Byte_keystone(asm: str, **kwarg) -> Tuple[str, int]:
    asm = preprocessText(asm)
    # print(asm)
    encoding, _ = ks.asm(asm)
    result = ""
    if encoding is None:
        return ""
    for i in encoding:
        result += f"{i:02X}"
    textAddr = kwarg.get("text", DEF_TEXT_ADDR)
    return result, textAddr

def asmStr2Byte_cross_complile(asm: str, tmpAsmPath="tmpAsm.s", tmpObjPath="tmpObj.o", **kwarg) -> Tuple[str, int]:
    asm = preprocessText(asm, globl=False, entry=True)
    with open(tmpAsmPath, "w") as f:
        f.write(asm)
    textAddr = kwarg.get("text", DEF_TEXT_ADDR)
    dataAddr = kwarg.get("data", DEF_DATA_ADDR)
    bssAddr = kwarg.get("bss", DEF_BSS_ADDR)
    cross_compile_cmd = f"aarch64-linux-gnu-gcc -march=armv8.2-a+crypto {tmpAsmPath} -o {tmpObjPath} " + \
                         f"-Ttext={hex(textAddr)} -Tdata={hex(dataAddr)} -Tbss={hex(bssAddr)}"
    # print(cross_compile_cmd)
    cross_compile_process = subprocess.run(cross_compile_cmd, shell=True,\
                                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if (cross_compile_process.returncode == 0):
        objDumpCmd = f"aarch64-linux-gnu-objdump --start-address={hex(textAddr)} -d {tmpObjPath}"
        # print(objDumpCmd)
        objDumpProcess = subprocess.run(objDumpCmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        if objDumpProcess.returncode == 0:
            # get result
            objDumpStr = objDumpProcess.stdout.decode()
            byteStr, entryAddr = parseProgramObjDump2AsmByte(objDumpStr)
            # print(objDumpStr)
            # print(f"parsed entry: {hex(entryAddr)}")
            # print(f"byteStr: {byteStr}")
            # NOTE: EntryAddr != text addr for init codes in real program
            return byteStr.upper(), entryAddr
        else:
            print(objDumpProcess.stderr.decode())
            raise Exception(f"Error in objdump: {objDumpProcess.stderr.decode()}")
            sys.exit(-1)
    else:
        errorStr = cross_compile_process.stderr.decode() if cross_compile_process.stderr else cross_compile_process.stdout.decode()
        print(errorStr)
        raise Exception(f"Error in cross compile: {errorStr}")
        if cross_compile_process.stderr:
            print(cross_compile_process.stderr.decode())
        else:
            print(cross_compile_process.stdout.decode())
        sys.exit(-1)


def asmStr2Byte_clang(asm: str, tmpAsmPath="tmpAsm.s", tmpObjPath="tmpObj.o", **kwarg) -> Tuple[str, int]:
    asm = preprocessText(asm)
    # get bytes from clang
    # dump to tmp and run clang
    with open(tmpAsmPath, "w") as f:
        f.write(asm)
    clangCmd = f"clang -c -target aarch64-none -march=armv8.1-a {tmpAsmPath} -o {tmpObjPath}"  # use "-march=armv8.1-a" to support lse
    clangProcess = subprocess.run(clangCmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if (clangProcess.returncode == 0):
        # run llvm objdump
        objDumpCmd = f"llvm-objdump-15 -d {tmpObjPath}"
        llvmObjDumpProcess = subprocess.run(objDumpCmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        if llvmObjDumpProcess.returncode == 0:
            # get result
            objDumpStr = llvmObjDumpProcess.stdout.decode()
            byteStr = parseLLVMObjDump2AsmByte(objDumpStr).upper()
            textAddr = kwarg.get("text", DEF_TEXT_ADDR)
            return byteStr, textAddr
        else:
            print(llvmObjDumpProcess.stderr.decode())
            sys.exit(-1)
    else:
        if clangProcess.stderr:
            print(clangProcess.stderr.decode())
        else:
            print(clangProcess.stdout.decode())
        sys.exit(-1)


def asmStr2Byte(asm: str, method="cross", **kwargs) -> Tuple[str, int]:
    # print(f"Using method {method} translating {asm}")
    if method == "clang":
        convert = asmStr2Byte_clang
    elif method == "keystone":
        convert = asmStr2Byte_keystone
    elif method == "cross":
        convert = asmStr2Byte_cross_complile
    else:
        print(f"Err: invalid method `{method}` for asmFile2Byte.")
        return None

    return convert(asm, **kwargs)


def asmFile2Byte(path: str, **kwargs) -> Tuple[str, int]:
    if not os.path.isfile(path):
        print(f"ERROR: {path} is not a file.")
        sys.exit(1)
    with open(path, "r") as f:
        content = f.read()
        byte, entryAddr = asmStr2Byte(content, **kwargs)
        return byte, entryAddr

def _bytes_to_debug_format(bytesStr: str, path: str):
    with open(path, 'r') as f:
        asm_instructions = [line.strip() for line in f.readlines()]
    asm_instructions = list(filter(lambda x: x.find(":") == -1, asm_instructions))
    # 将字节码按4字节为单位分割
    byte_chunks = [bytesStr[i:i+8] for i in range(0, len(bytesStr), 8)]
    
    # 按照字节块输出结果格式
    instructions = []
    for i, chunk in enumerate(byte_chunks):
        byte_seq = ''.join(f"\\x{chunk[i:i+2]}" for i in range(0, len(chunk), 2))
        instructions.append((byte_seq, asm_instructions[i]))  # 将指令部分置为空字符串 ""
    
    for instr in instructions:
        print(f"(b\"{instr[0]}\", \'{instr[1]}\'),")

    return instructions
