ldr x4, [x0]
    and w1, w1, 65535
    ldrb w5, [x4]
    sub w6, w5, 48
    cmp w6, 9
    cmp w2, 10
    cset w6, gt
    cmp w5, 96
    ccmp w6, 0, 4, gt
    add w6, w2, 86
    cmp w5, w6
    add x5, x4, 1
    str x5, [x0]
    ldr x6, [x3]
    cmp x5, x6
    ldrb w8, [x4, 1]
    cmp w8, w1
    ldrb w1, [x4, 2]
    sub w4, w1, 48
    cmp w4, 9
    add w4, w2, 47
    cmp w1, w4
    str x7, [x0]
    mov x5, x7
    ldr x6, [x3]
    cmp x6, x5
    cset w0, eq
    ret
