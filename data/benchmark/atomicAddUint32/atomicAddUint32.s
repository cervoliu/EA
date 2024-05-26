atomicAddUint32:
    ldxr    w1, [x0]        ; 从内存地址 x0 处加载原始值到寄存器 w1
    add     w1, w1, w2      ; 将寄存器 w2 的值加到寄存器 w1
    stxr    w3, w1, [x0]    ; 将寄存器 w1 的值存回内存地址 x0 处
    cbnz    w3, atomicAddUint32 ; 如果存储失败，则重新尝试