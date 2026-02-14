decode_one_utf8:
    ldr x9, [x0]
    ldrsb w8, [x9]
    tbnz w8, #31, L18
    mov w10, #0x1 // #1
    mov w8, #0x1 // #1
    b L60
L18:
    and w8, w8, #0xff
    and w10, w8, #0xe0
    cmp w10, #0xc0
    b.ne L34 // b.any
    mov w10, #0x2 // #2
    mov w8, #0x2 // #2
    b L60
L34:
    and w10, w8, #0xf0
    cmp w10, #0xe0
    b.ne L4c // b.any
    mov w10, #0x3 // #3
    mov w8, #0x3 // #3
    b L60
L4c:
    and w8, w8, #0xf8
    cmp w8, #0xf0
    b.ne L70 // b.any
    mov w10, #0x4 // #4
    mov w8, #0x4 // #4
L60:
    add x9, x9, x10
    str x9, [x0]
    mov w0, w8
    ret
L70:
    mov w0, wzr
    ret
