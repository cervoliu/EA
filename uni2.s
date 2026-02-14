decode_utf8_clz:
    ldr     x9, [x0]
    ldrb    w8, [x9]
    cmp     w8, #0x80
    b.lo    .L_ascii

    mvn     w10, w8
    lsl     w10, w10, #24
    clz     w10, w10
    
    // 检查是否是有效的多字节序列长度 (2, 3, 4)
    // 并且排除非法的过长编码 C0, C1
    // (clz(~0xC0 « 24) = 2, clz(~0xC1 « 24) = 2)
    // (clz(~0xE0 « 24) = 3)
    // tst w8, w10, lsl #1 是一种检查过长编码的技巧，但cmp更直观
    cmp     w10, #2
    b.lt    .L_invalid
    cmp     w10, #4
    b.gt    .L_invalid
   
    // 额外检查非法的 C0 和 C1
    cmp     w10, #2
    b.ne    .L_valid_multibyte
    cmp     w8, #0xC2
    b.lo    .L_invalid
.L_valid_multibyte:
    add     x9, x9, x10
    str     x9, [x0]
    mov     w0, w10
    ret
.L_ascii:
    add     x9, x9, #1
    str     x9, [x0]
    mov     w0, #1
    ret
.L_invalid:
    mov     w0, #0
    ret
