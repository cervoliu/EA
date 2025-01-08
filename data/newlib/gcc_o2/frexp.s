frexp:
fmov x2, d0
str wzr, [x0]
mov w4, #0x7fefffff // #2146435071
ubfx x1, x2, #32, #31
lsr x3, x2, #32
cmp w1, w4
b.hi .Ltmp1  // b.pmore
orr w2, w1, w2
cbz w2, .Ltmp1
mov w4, #0x0 // #0
tst x3, #0x7ff00000
b.ne .Ltmp0  // b.any
mov x1, #0x4350000000000000 // #4850376798678024192
fmov d31, x1
mov w4, #0xffffffca // #-54
fmul d0, d0, d31
fmov x1, d0
lsr x1, x1, #32
mov w3, w1
and w1, w1, #0x7fffffff
.Ltmp0:
fmov x2, d0
and w3, w3, #0x800fffff
asr w1, w1, #20
orr w3, w3, #0x3fe00000
sub w1, w1, #0x3fe
add w1, w1, w4
str w1, [x0]
bfi x2, x3, #32, #32
fmov d0, x2
.Ltmp1:
ret
