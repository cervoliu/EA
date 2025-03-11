__fpclassifyf:
fmov w9, s0
ands w8, w9, #0x7fffffff
b.eq .Ltmp0  // b.none
sub w10, w8, #0x800, lsl #12
lsr w10, w10, #24
cmp w10, #0x7f
b.cs .Ltmp1  // b.hs, b.nlast
mov w0, #0x4 // #4
ret
.Ltmp0:
mov w0, #0x2 // #2
ret
.Ltmp1:
mov w0, #0x3 // #3
cmp w9, #0x800, lsl #12
b.cc .Ltmp2  // b.lo, b.ul, b.last
mov w10, #0x7fffffff // #2147483647
add w9, w9, w10
mov w10, #0x7fffff // #8388607
cmp w9, w10
b.cc .Ltmp2  // b.lo, b.ul, b.last
mov w9, #0x7f800000 // #2139095040
cmp w8, w9
cset w0, eq // eq = none
.Ltmp2:
ret
