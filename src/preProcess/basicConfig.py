from keystone import Ks, KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN
from triton import TritonContext, ARCH
import logging

DEF_TEXT_ADDR = 0x400000
DEF_DATA_ADDR = 0x500000
DEF_BSS_ADDR = 0x600000

DEF_ASM_METHOD="cross"

REG_PREFFIX = "reg#"
MEM_MODEL_PREFIX = "memory#x"
STACK_MODEL_PREFIX = "stack#x"
DEF_MEM_MODEL_PREFIX = "defMem"
DEF_STACK_MODEL_PREFIX = "defStack"

ks = Ks(KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN)

_ctx = TritonContext(ARCH.AARCH64)

logging.basicConfig(level=logging.INFO,
                    format='%(asctime)s [%(levelname)s] %(message)s')