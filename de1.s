adpcm_decoder:
    ldrb w4, [x3, #2]
    adrp x13, g_info
    add x13, x13, #0x0
    ldrsh w5, [x3]
    mov w8, w4
    mov w6, w5
    ldr w7, [x13, w4, sxtw #2]
    cmp w2, #0x0
    b.le L234
    add x12, x1, w2, sxtw #1
    add x17, x13, #0x170
    mov w8, #0x0 // #0
    mov w16, #0x58 // #88
    mov w15, #0xffff8000 // #-32768
    mov w9, #0x7fff // #32767
    nop
L1a0:
    mov x2, x0
    and w6, w14, #0xf
    cbnz w8, L1b8
    ldrsb w14, [x2], #1
    mov x0, x2
    ubfx x6, x14, #4, #4
L1b8:
    ldr w11, [x17, w6, sxtw #2]
    asr w2, w7, #3
    add w10, w2, w7
    eor w8, w8, #0x1
    add w4, w4, w11
    cmp w4, #0x58
    csel w4, w4, w16, le
    cmp w4, #0x0
    csel w4, w4, wzr, ge // ge = tcont
    tst x6, #0x4
    csel w2, w10, w2, ne // ne = any
    tst x6, #0x2
    add w10, w2, w7, asr #1
    csel w2, w10, w2, ne // ne = any
    tst x6, #0x1
    add w10, w2, w7, asr #2
    ldr w7, [x13, w4, sxtw #2]
    csel w2, w10, w2, ne // ne = any
    tst x6, #0x8
    sub w6, w5, w2
    add w2, w2, w5
    csel w2, w2, w6, eq // eq = none
    cmn w2, #0x8, lsl #12
    csel w5, w2, w15, ge // ge = tcont
    cmp w5, w9
    csel w5, w5, w9, le
    sxth w6, w5
    strh w6, [x1], #2
    cmp x1, x12
    b.ne L1a0 // b.any
    and w8, w4, #0xff
L234:
    strh w6, [x3]
    strb w8, [x3, #2]
    ret

.data
g_info:
.size g_info, 256
