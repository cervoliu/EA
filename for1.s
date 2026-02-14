func:
    cmp w0, #0x1
    b.lt L78 // b.tstop
    mov x9, #0x8fe5 // #36837
    mov w8, w0
    mov w10, #0xca07 // #51719
    movk x9, #0x12a2, lsl #16
    mov w11, #0x2f99 // #12185
    mov w12, wzr
    movk x9, #0x5f31, lsl #32
    mov x0, xzr
    mov w8, w8
    movk x9, #0x8970, lsl #48
    movk w10, #0x3b9a, lsl #16
    movk w11, #0x44b8, lsl #16
L38:
    ldrsw x13, [x1], #4
    subs x8, x8, #0x1
    smaddl x14, w13, w12, x0
    add w12, w13, w12
    smull x16, w12, w11
    smulh x15, x14, x9
    add x15, x15, x14
    asr x13, x15, #29
    add x13, x13, x15, lsr #63
    lsr x15, x16, #63
    asr x16, x16, #60
    msub x0, x13, x10, x14
    add w13, w16, w15
    msub w12, w13, w10, w12
    b.ne L38 // b.any
    ret
L78:
    mov w0, wzr
    ret
