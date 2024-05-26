atomicSwap64:
    ldaxr    x1, [x0]        ; 从内存地址 x0 处加载原始值到寄存器 x1
    stxr    w3, x2, [x0]    ; 将寄存器 x2 的值存回内存地址 x0 处
    cbnz    w3, atomicSwap64 ; 如果存储失败，则重新尝试
