__fpclassifyf:
fmov w1, s0
mov w0, #0x2 // #2
ands w1, w1, #0x7fffffff
b.eq .Ltmp0  // b.none
sub w3, w1, #0x800, lsl #12
mov w0, #0x4 // #4
mov w2, #0x7effffff // #2130706431
cmp w3, w2
b.ls .Ltmp0  // b.plast
sub w3, w1, #0x1
mov w0, #0x3 // #3
mov w2, #0x7ffffe // #8388606
cmp w3, w2
b.ls .Ltmp0  // b.plast
mov w0, #0x7f800000 // #2139095040
cmp w1, w0
cset w0, eq // eq = none
.Ltmp0:
ret
