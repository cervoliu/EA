strncat_optimized:
    // 保存原始目标地址
    mov x3, x0
    
    // === 第一部分：快速查找字符串末尾 ===
    // 对齐检查并处理
    ands x8, x0, #7
    b.eq .Laligned_search
    
    // 处理未对齐的前几个字节
.Lunaligned_start:
    ldrb w9, [x0], #1
    cbz w9, .Lfound_end
    subs x8, x8, #1
    b.ne .Lunaligned_start
    
.Laligned_search:
    // 正确加载魔数常量
    mov x9, #0xfefefefefefefefe
    movk x9, #0xfeff        // 修正最低16位为 0xfeff
    mov x10, #0x8080
    movk x10, #0x8080, lsl #16
    movk x10, #0x8080, lsl #32
    movk x10, #0x8080, lsl #48
    
.Lsearch_loop:
    ldr x11, [x0], #8
    sub x12, x11, x9
    bic x12, x12, x11
    tst x12, x10
    b.eq .Lsearch_loop
    
    // 找到包含\0的8字节块，精确定位
    sub x0, x0, #8
.Lfind_exact:
    ldrb w11, [x0], #1
    cbnz w11, .Lfind_exact
    sub x0, x0, #1
    
.Lfound_end:
    // === 第二部分：优化的字符串复制 ===
    cbz x2, .Ldone
    
    // 如果长度>=16，使用批量复制
    cmp x2, #16
    b.lt .Lsmall_copy
    
    // 检查源地址对齐情况
    ands x8, x1, #7
    b.ne .Lsmall_copy  // 简化：未对齐时使用简单复制
    
.Laligned_copy:
    // 8字节批量复制
    mov x5, x2          // 保存剩余长度
    
.Lcopy_8bytes:
    cmp x5, #8
    b.lt .Lcopy_remainder
    
    ldr x11, [x1], #8
    
    // 检查这8个字节中是否有\0
    mov x12, x11
    sub x13, x12, x9
    bic x13, x13, x12
    tst x13, x10
    b.ne .Lhandle_null_in_word
    
    str x11, [x0], #8
    sub x5, x5, #8
    b .Lcopy_8bytes
    
.Lhandle_null_in_word:
    // 找到null，逐字节复制
    mov x4, #0
.Lcopy_null_word:
    strb w11, [x0, x4]
    cbz w11, .Ldone
    lsr x11, x11, #8
    add x4, x4, #1
    cmp x4, #8
    b.lt .Lcopy_null_word
    b .Ldone
    
.Lcopy_remainder:
    // 处理剩余的少于8个字节
    mov x4, #0
.Lremainder_loop:
    cmp x4, x5
    b.eq .Ladd_null
    ldrb w10, [x1, x4]
    strb w10, [x0, x4]
    cbz w10, .Ldone
    add x4, x4, #1
    b .Lremainder_loop
    
.Lsmall_copy:
    // 小数据量复制
    mov x4, #0
.Lcopy_loop:
    ldrb w10, [x1, x4]
    strb w10, [x0, x4]
    cbz w10, .Ldone
    add x4, x4, #1
    cmp x4, x2
    b.ne .Lcopy_loop
    
.Ladd_null:
    strb wzr, [x0, x5]
    b .Ldone
    
.Ldone:
    mov x0, x3          // 返回原始目标地址
    ret
