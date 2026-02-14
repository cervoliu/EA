Advance_v1:
    ldr	x4, [x0]
    and	w1, w1, #0xffff
    ldrb	w5, [x4]
    sub	w6, w5, #0x30
    cmp	w6, #0x9
    b.hi	Lbc
    add	w6, w2, #0x2f
    cmp	w5, w6
    b.gt	Lbc
L84:
    add	x5, x4, #0x1
    str	x5, [x0]
    ldr	x6, [x3]
    cmp	x5, x6
    b.eq	L114
L98:
    add	x7, x4, #0x2
    cmp	x6, x7
    b.eq	L11c
    ldrb	w8, [x4, #1]
    cmp	w8, w1
    b.eq	L124
Lb0:
    cmp	x6, x5
    cset	w0, eq
    ret
Lbc:
    cmp	w2, #0xa
    cset	w6, gt
    cmp	w5, #0x60
    ccmp	w6, #0x0, #0x4, gt
    b.ne	Lf4
    cmp	w5, #0x40
    ccmp	w6, #0x0, #0x4, gt
    b.ne	L170
Ldc:
    add	x4, x4, #0x1
    str	x4, [x0]
    ldr	x0, [x3]
    cmp	x0, x4
    cset	w0, eq
    ret
Lf4:
    add	w6, w2, #0x56
    cmp	w5, w6
    b.gt	Ldc
    add	x5, x4, #0x1
    str	x5, [x0]
    ldr	x6, [x3]
    cmp	x5, x6
    b.ne	L98
L114:
    mov	w0, #0x1
    ret
L11c:
    mov	w0, #0x0
    ret
L124:
    ldrb	w1, [x4, #2]
    sub	w4, w1, #0x30
    cmp	w4, #0x9
    b.hi	L140
    add	w4, w2, #0x2f
    cmp	w1, w4
    b.le	L160
L140:
    cmp	w2, #0xa
    cset	w4, gt
    cmp	w1, #0x60
    ccmp	w4, #0x0, #0x4, gt
    b.eq	L180
    add	w2, w2, #0x56
    cmp	w1, w2
    b.gt	Lb0
L160:
    str	x7, [x0]
    mov	x5, x7
    ldr	x6, [x3]
    b	Lb0
L170:
    add	w6, w2, #0x36
    cmp	w5, w6
    b.le	L84
    b	Ldc
L180:
    cmp	w1, #0x40
    ccmp	w4, #0x0, #0x4, gt
    b.eq	Lb0
    add	w2, w2, #0x36
    cmp	w1, w2
    b.le	L160
    b	Lb0
    nop
