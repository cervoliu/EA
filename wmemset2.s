wmemset_balanced:
    cbz x2, .Lret
    mov x3, x0              // 保存返回值
    
    // 准备NEON寄存器
    dup v0.4s, w1
    dup v1.4s, w1
    
    // 小数据量快速路径
    cmp x2, #8
    b.hi .Lmore_than_8
    
    // 1-8个元素
    cmp x2, #4
    b.hi .L5to8
    b.eq .L4
    
    // 1-3个元素
    str w1, [x0]
    cmp x2, #2
    b.lo .Lret
    str w1, [x0, x2, lsl #2]
    str w1, [x0, #4]
    mov x0, x3
    ret
    
.L4:
    str q0, [x0]
    mov x0, x3
    ret
    
.L5to8:
    str q0, [x0]
    add x8, x0, x2, lsl #2
    str q0, [x8, #-16]
    mov x0, x3
    ret
    
.Lmore_than_8:
    // 大于8个元素，使用循环
    mov x8, x0
    
    // 每次处理8个元素
    lsr x9, x2, #3
    cbz x9, .Lremainder
    
    // 检查是否值得展开
    cmp x9, #4
    b.lo .Lsimple_loop
    
    // 展开的循环（每次32个元素）
.Lunrolled_loop:
    stp q0, q1, [x8]
    stp q0, q1, [x8, #32]
    stp q0, q1, [x8, #64]
    stp q0, q1, [x8, #96]
    add x8, x8, #128
    subs x9, x9, #4
    cmp x9, #4
    b.hs .Lunrolled_loop
    
    cbz x9, .Lremainder
    
.Lsimple_loop:
    stp q0, q1, [x8], #32
    subs x9, x9, #1
    b.ne .Lsimple_loop
    
.Lremainder:
    // 处理剩余元素
    ands x10, x2, #7
    b.eq .Lret
    
    // 使用尾部重叠技术
    add x8, x3, x2, lsl #2
    cmp x10, #4
    b.ls .Lsmall_tail
    stp q0, q1, [x8, #-32]
    mov x0, x3
    ret
    
.Lsmall_tail:
    str q0, [x8, #-16]
    
.Lret:
    mov x0, x3
    ret
