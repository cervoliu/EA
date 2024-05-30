atomicAddUint64:
    ldxr    x1, [x0]        ; 从内存地址 x0 处加载原始值到寄存器 x1
    add     x1, x1, x2      ; 将寄存器 x2 的值加到寄存器 x1
    stxr    w3, x1, [x0]    ; 将寄存器 x1 的值存回内存地址 x0 处
    cbnz    w3, atomicAddUint64 ; 如果存储失败，则重新尝试