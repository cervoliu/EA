atomicOrr:
    ldaxr   w1, [x0]        ; 从内存地址 x0 处加载原始值到寄存器 w1
    orr     w1, w1, w2      ; 执行原子的 OR 操作，将寄存器 w1 的值与第二个参数进行按位或运算，并将结果存回 w1
    stxr    w3, w1, [x0]    ; 将寄存器 w1 的值存回内存地址 x0 处，并将存储结果存储到 w3
    cbnz    w3, atomicOrr   ; 如果存储失败，则重新尝试
  ;  mov     w0, w1
