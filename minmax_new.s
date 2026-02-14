minmax_direct_values:
    // 初始化
    ldr w12, [x0]        ; min_val = first
    ldr w13, [x0, #4]    ; max_val = second
    
    // 比较并交换如果需要
    cmp w13, w12
    b.ge no_swap
    mov w14, w12         ; swap min_val和max_val
    mov w12, w13
    mov w13, w14
no_swap:
    
    // 主循环中直接更新值
    cmp w16, w12
    csel w12, w16, w12, lt  ; 更新min_val
    cmp w15, w13  
    csel w13, w15, w13, gt  ; 更新max_val
    
    // 最后直接返回值
    orr x0, x12, x13, lsl 32
    ret
