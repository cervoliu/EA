frexp:
fmov x1, d0
lsr x3, x1, #32
ubfx x1, x1, #32, #31
mov w2, w1
str wzr, [x0]
mov w4, #0x7fefffff // #2146435071
cmp w1, w4
b.gt .Ltmp1
fmov x4, d0
orr w4, w1, w4
cbz w4, .Ltmp1
mov w4, #0xfffff // #1048575
cmp w1, w4
b.gt .Ltmp0
mov x1, #0x4350000000000000 // #4850376798678024192
fmov d31, x1
fmul d0, d0, d31
fmov x2, d0
lsr x2, x2, #32
mov w3, w2
and w2, w2, #0x7fffffff
mov w1, #0xffffffca // #-54
str w1, [x0]
.Ltmp0:
asr w2, w2, #20
sub w2, w2, #0x3fe
ldr w1, [x0]
add w1, w1, w2
str w1, [x0]
fmov x0, d0
and w3, w3, #0x800fffff
orr w3, w3, #0x3fe00000
bfi x0, x3, #32, #32
fmov d0, x0
.Ltmp1:
ret
