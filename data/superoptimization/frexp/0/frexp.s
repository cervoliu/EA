frexp:
fmov x8, d0
str wzr, [x0]
lsr x9, x8, #32
ubfx x10, x8, #32, #31
ubfx w11, w9, #20, #11
orr w12, w10, w8
cmp w11, #0x7fe
ccmp w12, #0x0, #0x4, ls // ls = plast
b.eq .Ltmp2  // b.none
lsr w11, w10, #20
cbnz w11, .Ltmp0
mov x8, #0x4350000000000000 // #4850376798678024192
mov w11, #0xffffffca // #-54
fmov d1, x8
fmul d0, d0, d1
fmov x8, d0
lsr x9, x8, #32
ubfx x10, x8, #32, #31
b .Ltmp1
.Ltmp0:
mov w11, wzr
.Ltmp1:
lsl x9, x9, #32
and x8, x8, #0xffffffff
and x9, x9, #0x800fffffffffffff
orr x8, x9, x8
add w9, w11, w10, lsr #20
orr x8, x8, #0x3fe0000000000000
sub w9, w9, #0x3fe
fmov d0, x8
str w9, [x0]
.Ltmp2:
ret
