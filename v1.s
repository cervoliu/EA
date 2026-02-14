ldr	x4, [x0]
    and	w1, w1, #0xffff
    ldrb	w5, [x4]
    sub	w6, w5, #0x30
    cmp	w6, #0x9
    cmp	w2, #0xa
    cset	w6, gt
    cmp	w5, #0x60
    ccmp	w6, #0x0, #0x4, gt
    cmp	w5, #0x40
    ccmp	w6, #0x0, #0x4, gt
    add	w6, w2, #0x36
    cmp	w5, w6
    add	x5, x4, #0x1
    str	x5, [x0]
    ldr	x6, [x3]
    cmp	x5, x6
    add	x7, x4, #0x2
    cmp	x6, x7
    ldrb	w8, [x4, #1]
    cmp	w8, w1
    ldrb	w1, [x4, #2]
    sub	w4, w1, #0x30
    cmp	w4, #0x9
    add	w4, w2, #0x2f
    cmp	w1, w4
    str	x7, [x0]
    mov	x5, x7
    ldr	x6, [x3]
    cmp	x6, x5
    cset	w0, eq
    ret
