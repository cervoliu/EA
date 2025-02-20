frexp:
fmov x10, d0
str wzr, [x0]
lsr x9, x10, #32
ubfx x8, x10, #32, #31
ubfx w11, w9, #20, #11
orr w10, w8, w10
cmp w11, #0x7fe
ccmp w10, #0x0, #0x4, ls // ls = plast
b.eq .Ltmp1  // b.none
lsr w10, w8, #20
cbnz w10, .Ltmp0
mov x8, #0x4350000000000000 // #4850376798678024192
mov w11, #0xffffffca // #-54
fmov d1, x8
str w11, [x0]
fmul d0, d0, d1
fmov x8, d0
ubfx x10, x8, #32, #31
lsr x9, x8, #32
mov w8, w10
.Ltmp0:
fmov x11, d0
lsl x9, x9, #32
and x9, x9, #0x800fffffffffffff
ldr w10, [x0]
and x11, x11, #0xffffffff
orr x9, x9, x11
add w8, w10, w8, lsr #20
orr x9, x9, #0x3fe0000000000000
sub w8, w8, #0x3fe
fmov d0, x9
str w8, [x0]
.Ltmp1:
ret
