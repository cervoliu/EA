frexpf:
fmov w2, s0
mov w3, #0x7f7fffff // #2139095039
and w1, w2, #0x7fffffff
sub w4, w1, #0x1
cmp w4, w3
b.cs .Ltmp2  // b.hs, b.nlast
mov w3, #0x0 // #0
tst w2, #0x7f800000
b.eq .Ltmp1  // b.none
asr w1, w1, #23
and w2, w2, #0x807fffff
sub w1, w1, #0x7e
orr w2, w2, #0x3f000000
add w1, w1, w3
fmov s0, w2
str w1, [x0]
.Ltmp0:
ret
.Ltmp1:
movi v31.2s, #0x4c, lsl #24
mov w3, #0xffffffe7 // #-25
fmul s31, s0, s31
fmov w2, s31
and w1, w2, #0x7fffffff
and w2, w2, #0x807fffff
orr w2, w2, #0x3f000000
fmov s0, w2
asr w1, w1, #23
sub w1, w1, #0x7e
add w1, w1, w3
str w1, [x0]
b .Ltmp0
.Ltmp2:
str wzr, [x0]
ret