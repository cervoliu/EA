func:
    cmp w0, #0
    ble .Lzero
    mov w8, w0
    mov x9, #0x8fe5
    mov x0, xzr
    mov w10, #0xca07
    mov w12, wzr
    movk x9, #0x12a2, lsl #16
    movk w10, #0x3b9a, lsl #16
    movk x9, #0x5f31, lsl #32
    movk x9, #0x8970, lsl #48
.loop:
    ldrsw x13, [x1], #4
    smaddl x14, w13, w12, x0
    smulh x15, x14, x9
    add x15, x15, x14
    asr x16, x15, #29
    add x16, x16, x15, lsr #63
    msub x0, x16, x10, x14
    add w12, w12, w13
    cmp w12, w10
    b.lt .Lskip
    sub w12, w12, w10
.Lskip:
    subs w8, w8, #1
    b.ne .loop
    ret
.Lzero:
    mov w0, wzr
    ret
