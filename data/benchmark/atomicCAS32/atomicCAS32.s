atomicCompareAndStore32:
    ldaxr   w1, [x0]            ; 从内存地址 x0 处加载原始值到寄存器 w1
    cmp     w1, w2              ; 比较加载的值与第二个参数
    b.ne    StoreFailed         ; 如果不相等，则跳转到存储失败的标签
next1:
    stxr    w3, w3, [x0]        ; 尝试将寄存器 w3 的值存回内存地址 x0 处
    cbnz    w3, atomicCompareAndStore32 ; 如果存储失败，则重试
next2:
    mov     w1, #1              ; 存储成功
    b   Exit

StoreFailed:
    mov     w1, #0              ; 存储失败

Exit:
