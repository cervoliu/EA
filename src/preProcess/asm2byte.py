from __future__ import print_function

import os
import subprocess
import sys

from keystone import *

from processUtils import strip_labels_and_comments, parseObjDump2AsmByte, toLittleEndian

# ks = Ks(KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN)
# ks = Ks(KS_ARCH_ARM, KS_MODE_ARM)
ks = Ks(KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN)

# input: asm str ; output: asm str represent in byte
def asmStr2Byte_keystone(asm: str, **kwarg) -> str:
    asm = strip_labels_and_comments(asm)
    encoding, _ = ks.asm(asm)
    result = ""
    if encoding is None:
        return ""
    for i in encoding:
        result += f"{i:02X}"
    return result


def asmStr2Byte_clang(asm: str, tmpAsmPath="tmpAsm.s", tmpObjPath="tmpObj.o", **kwarg) -> str:
    asm = strip_labels_and_comments(asm)
    # get bytes from clang
    # dump to tmp and run clang
    with open(tmpAsmPath, "w") as f:
        f.write(asm)
    clangCmd = f"clang -c -target aarch64-none {tmpAsmPath} -o {tmpObjPath} -march=armv8.1-a"  # use "-march=armv8.1-a" to support lse
    clangProcess = subprocess.run(clangCmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if (clangProcess.returncode == 0):
        # run llvm objdump
        objDumpCmd = f"llvm-objdump-15 -d {tmpObjPath}"
        llvmObjDumpProcess = subprocess.run(objDumpCmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        if llvmObjDumpProcess.returncode == 0:
            # get result
            objDumpStr = llvmObjDumpProcess.stdout.decode()
            byteStr = parseObjDump2AsmByte(objDumpStr).upper()
            return byteStr
        else:
            print(llvmObjDumpProcess.stderr.decode())
            sys.exit(-1)
    else:
        if clangProcess.stderr:
            print(clangProcess.stderr.decode())
        else:
            print(clangProcess.stdout.decode())
        sys.exit(-1)


def asmStr2Byte(asm: str, method="clang") -> str:
    # debug_print(f"Using method {method} translating {asm}")
    if method == "clang":
        convert = asmStr2Byte_clang
    elif method == "keystone":
        convert = asmStr2Byte_keystone
    else:
        print(f"Err: invalid method `{method}` for asmFile2Byte.")
        return None

    return convert(asm)


def asmFile2Byte(path: str, method="clang", delim="") -> str:
    if not os.path.isfile(path):
        print(f"ERROR: {path} is not a file.")
        sys.exit(1)

    if delim and method != "clang":
        print(f"ERROR: {method} is not capable of delimeter.")
        sys.exit(1)

    result = ""
    with open(path, "r") as f:
        # content = f.read()
        # result = asmStr2Byte(content, method=method) 
        if delim:
            for line in f:
                asmByte = asmStr2Byte(line, method=method)
                if asmByte:
                    result += asmByte + delim
        else:
            content = f.read()
            result = asmStr2Byte(content, method=method)
        # debug_print("!!!", result)
        return result

def asmFile2Global(path: str, method="clang", tmpAsmPath="tmpAsm.s", tmpObjPath="tmpObj.o") -> list:
    # 假定这个函数正好在asmFile2Byte之后调用, tmpObjPath文件创建且未被清理。
    # run llvm objdump
    if not path or method != "clang":
        return None
    
    objDumpCmd = f"llvm-objdump-15 -d {tmpObjPath}"
    llvmObjDumpProcess = subprocess.run(objDumpCmd, shell=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if llvmObjDumpProcess.returncode == 0:
        # get result
        objDumpStr = llvmObjDumpProcess.stdout.decode()
        global_vars = parseObjDump2Global(objDumpStr)
        return global_vars
    else:
        # unknown error, suppose to not have globals
        return None    

if __name__ == '__main__':
#     method = "keystone"
#     asmStr = '''
#     cmp x0, x1
#     b.ne l
#     add x0, x0, #1
# l:
#     add x0, x0, x1
#     ret
# '''
#     debug_print(f"Origin Asm: {asmStr}")
#     debug_print(f"Convert to {asmStr2Byte(asmStr, method=method)}")
#     file_path = "/home/arm64/Desktop/EA/data/tmpTests/testAsm.s"
#     debug_print(f"Test converting same str in file {file_path}")
#     debug_print(f"Convert to {asmFile2Byte(file_path, method=method)}")
    # tmp_path = "/home/arm64/Desktop/EA/data/tmpTests/ldadd.s"
    tmp_path = "/home/q1w2e3r4/EA/EA/data/tmpTests/testAsm.s"
    print(f"Test converting same str in file {tmp_path}")
    print(f"Convert to {asmFile2Byte(tmp_path, method='clang')}")
