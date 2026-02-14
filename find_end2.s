find_end:
    cmp x2, x3
    b.eq L400800 // b.none
    cmp x0, x1
    b.eq L4007fc // b.none
    ldr w8, [x2]
    mov x9, x0
    mov x0, x1
L4007a4:
    ldr w10, [x9]
    cmp w10, w8
    b.eq L4007c0 // b.none
L4007b0:
    add x9, x9, #0x4
    cmp x9, x1
    b.ne L4007a4 // b.any
    b L4007fc
L4007c0:
    mov w10, #0x4 // #4
L4007c4:
    add x11, x2, x10
    cmp x11, x3
    b.eq L4007f4 // b.none
    add x12, x9, x10
    cmp x12, x1
    b.eq L4007fc // b.none
    ldr w12, [x12]
    ldr w11, [x11]
    add x10, x10, #0x4
    cmp w12, w11
    b.eq L4007c4 // b.none
    b L4007b0
L4007f4:
    mov x0, x9
    b L4007b0
    mov x1, x0
L400800:
    mov x0, x1
L4007fc:
    ret
