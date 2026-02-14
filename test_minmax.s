_Z19std_minmax_noinlineRKSt6vectorIiSaIiEE:
    ldp x9, x10, [x0]
    mov x11, x9
    ldr w8, [x11], #4
    cmp x11, x10
    b.eq L79bc // b.none
    ldr w12, [x9, #4]
    add x11, x9, #0x8
    cmp w12, w8
    csel w9, w12, w8, lt // lt = tstop
    csel w8, w12, w8, gt
    cmp x11, x10
    b.eq L79b0 // b.none
L797c:
    ldr w12, [x11], #4
    cmp x11, x10
    b.eq L79c8 // b.none
    ldr w13, [x11], #4
    cmp w13, w12
    csel w14, w13, w12, lt // lt = tstop
    csel w12, w13, w12, gt
    cmp w14, w9
    csel w9, w14, w9, lt // lt = tstop
    cmp w12, w8
    csel w8, w12, w8, gt
    cmp x11, x10
    b.ne L797c // b.any
L79b0:
    mov w9, w9
    orr x0, x9, x8, lsl #32
    ret
L79bc:
    mov w9, w8
    orr x0, x9, x8, lsl #32
    ret
L79c8:
    cmp w12, w8
    csel w10, w12, w8, gt
    cmp w12, w9
    csel w9, w12, w9, lt // lt = tstop
    csel w8, w8, w10, lt // lt = tstop
    mov w9, w9
    orr x0, x9, x8, lsl #32
    ret
