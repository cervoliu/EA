swap_ranges:
    cmp x0, x2
    mov w8, w5
    b.ne L8588 // b.any
    cmp w1, w3
    b.eq L8600 // b.none
L8588:
    mov w9, #0x1 // #1
L858c:
    lsl x11, x9, x1
    lsl x10, x9, x8
    ldr x12, [x0]
    ldr x13, [x4]
    orr x14, x12, x11
    bic x15, x12, x11
    and x11, x12, x11
    tst x13, x10
    csel x12, x15, x14, eq // eq = none
    str x12, [x0]
    cbz x11, L85c4
    ldr x11, [x4]
    orr x10, x11, x10
    b L85cc
L85c4:
    ldr x11, [x4]
    bic x10, x11, x10
L85cc:
    cmp w1, #0x3f
    str x10, [x4]
    cset w11, eq // eq = none
    csinc w1, wzr, w1, eq // eq = none
    cmp w8, #0x3f
    add x0, x0, w11, uxtw #3
    cset w10, eq // eq = none
    csinc w8, wzr, w8, eq // eq = none
    add x4, x4, w10, uxtw #3
    cmp x0, x2
    b.ne L858c // b.any
    cmp w1, w3
    b.ne L858c // b.any
L8600:
    and x9, x5, #0xffffffff00000000
    mov w8, w8
    mov x0, x4
    orr x1, x9, x8
    ret
