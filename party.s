partition_with_equals_on_right:
    sub x8, x1, x0
    lsr x8, x8, #2
    cmp w8, #0x3
    b.ge L2aa0 // b.tcont
    mov w1, #0x1 // #1
    ret
L2aa0:
    ldr w9, [x0]
    mov x8, xzr
L2aa8:
    add x10, x0, x8
    add x8, x8, #0x4
    ldr w11, [x10, #4]
    cmp w11, w9
    b.lt L2aa8 // b.tstop
    add x10, x0, x8
    cmp x8, #0x4
    sub x8, x10, #0x4
    b.eq L2ae8 // b.none
L2acc:
    ldr w12, [x1, #-4]!
    cmp w12, w9
    b.ge L2acc // b.tcont
    b L2af0
L2adc:
    ldr w12, [x1, #-4]!
    cmp w12, w9
    b.lt L2af0 // b.tstop
L2ae8:
    cmp x10, x1
    b.cc L2adc // b.lo, b.ul, b.last
L2af0:
    cmp x10, x1
    b.cs L2b30 // b.hs, b.nlast
    ldr w13, [x1]
    mov x12, x1
    mov x8, x10
L2b04:
    str w13, [x8]
    str w11, [x12]
L2b0c:
    ldr w11, [x8, #4]!
    cmp w11, w9
    b.lt L2b0c // b.tstop
L2b18:
    ldr w13, [x12, #-4]!
    cmp w13, w9
    b.ge L2b18 // b.tcont
    cmp x8, x12
    b.cc L2b04 // b.lo, b.ul, b.last
    sub x8, x8, #0x4
L2b30:
    cmp x8, x0
    b.eq L2b40 // b.none
    ldr w11, [x8]
    str w11, [x0]
L2b40:
    cmp x10, x1
    mov x0, x8
    str w9, [x8]
    cset w1, cs // cs = hs, nlast
    ret
