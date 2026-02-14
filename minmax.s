_ZNSt3__16minmaxB8ne180100IiEENS_4pairIT_S2_EESt16initializer_listIS2_E:
    cmp x1, #0x2
    mov x9, x0
    mov x8, x0
    b.cc L401080 // b.lo, b.ul, b.last
    mov x8, x0
    ldr w12, [x0]
    ldr w11, [x8, #4]!
    cmp w11, w12
    csel x9, x8, x0, lt // lt = tstop
    csel x8, x0, x8, lt // lt = tstop
    cmp x1, #0x2
    b.eq L401080 // b.none
    lsl x14, x1, #2
    cmp w11, w12
    add x10, x0, #0x8
    csel w13, w11, w12, gt
    csel w12, w11, w12, lt // lt = tstop
    sub x11, x14, #0xc
    b L40103c
L401014:
    cmp w16, w12
    csel w12, w16, w12, lt // lt = tstop
    csel x9, x10, x9, lt // lt = tstop
    cmp w15, w13
    csel w13, w15, w13, gt
    csel x8, x8, x14, lt // lt = tstop
    sub x11, x11, #0x8
    add x10, x10, #0x8
    cmn x11, #0x4
    b.eq L401080 // b.none
L40103c:
    cbz x11, L401090
    ldp w16, w15, [x10]
    add x14, x10, #0x4
    cmp w15, w16
    b.ge L401014 // b.tcont
    ldr w12, [x9]
    ldr w13, [x8]
    cmp w15, w12
    csel w12, w15, w12, lt // lt = tstop
    csel x9, x14, x9, lt // lt = tstop
    cmp w16, w13
    csel w13, w16, w13, gt
    csel x8, x8, x10, lt // lt = tstop
    sub x11, x11, #0x8
    add x10, x10, #0x8
    cmn x11, #0x4
    b.ne L40103c // b.any
L401080:
    ldr w9, [x9]
    ldr w8, [x8]
    orr x0, x9, x8, lsl #32
    ret
L401090:
    ldr w11, [x10]
    ldr w12, [x9]
    cmp w11, w12
    b.ge L4010b0 // b.tcont
    ldr w9, [x10]
    ldr w8, [x8]
    orr x0, x9, x8, lsl #32
    ret
L4010b0:
    ldr w12, [x8]
    cmp w11, w12
    csel x8, x8, x10, lt // lt = tstop
    ldr w9, [x9]
    ldr w8, [x8]
    orr x0, x9, x8, lsl #32
    ret
