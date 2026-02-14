is_heap_until:
    sub x9, x1, x0
    mov x8, x0
    mov x0, x1
    asr x9, x9, #2
    subs x9, x9, #0x2
    b.lt L400740 // b.tstop
    lsr x10, x9, #1
    add x0, x8, #0x8
    add x10, x10, #0x1
L400700:
    ldr w11, [x8]
    ldur w12, [x0, #-4]
    cmp w11, w12
    b.lt L40073c // b.tstop
    cbz x9, L400734
    ldr w12, [x0]
    cmp w11, w12
    b.lt L400740 // b.tstop
    subs x10, x10, #0x1
    add x8, x8, #0x4
    sub x9, x9, #0x2
    add x0, x0, #0x8
    b.ne L400700 // b.any
L400734:
    mov x0, x1
    ret
L40073c:
    sub x0, x0, #0x4
L400740:
    ret
