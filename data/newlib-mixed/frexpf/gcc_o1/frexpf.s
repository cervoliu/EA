frexpf:
fmov w1, s0
str wzr, [x0]
ands w2, w1, #0x7fffffff
mov w3, #0x7f7fffff // #2139095039
ccmp w2, w3, #0x0, ne // ne = any
b.gt .Ltmp1
mov w3, #0x7fffff // #8388607
cmp w2, w3
b.gt .Ltmp0
movi v31.2s, #0x4c, lsl #24
fmul s31, s0, s31
fmov w1, s31
and w2, w1, #0x7fffffff
mov w3, #0xffffffe7 // #-25
str w3, [x0]
.Ltmp0:
asr w2, w2, #23
sub w2, w2, #0x7e
ldr w3, [x0]
add w2, w3, w2
str w2, [x0]
and w1, w1, #0x807fffff
orr w0, w1, #0x3f000000
fmov s0, w0
.Ltmp1:
ret
