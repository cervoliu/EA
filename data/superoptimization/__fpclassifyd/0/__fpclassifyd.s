__fpclassifyd:
fmov x8, d0
mov w11, #0x80000000 // #-2147483648
mov w0, #0x2 // #2
cmp w8, #0x0
lsr x9, x8, #32
cset w10, eq // eq = none
cmp w9, w11
orr w12, w9, w8
cset w11, eq // eq = none
cbz w12, .Ltmp3
and w10, w10, w11
tbnz w10, #0, .Ltmp3
and w10, w9, #0x7fffffff
sub w11, w10, #0x100, lsl #12
lsr w11, w11, #21
cmp w11, #0x3ff
b.cs .Ltmp0  // b.hs, b.nlast
mov w0, #0x4 // #4
ret
.Ltmp0:
cmp w9, #0x100, lsl #12
b.cs .Ltmp1  // b.hs, b.nlast
mov w0, #0x3 // #3
ret
.Ltmp1:
tbz x8, #63, .Ltmp2
lsr w9, w9, #20
cmp w9, #0x801
b.cs .Ltmp2  // b.hs, b.nlast
mov w0, #0x3 // #3
ret
.Ltmp2:
cmp w8, #0x0
mov w8, #0x7ff00000 // #2146435072
cset w9, eq // eq = none
cmp w10, w8
cset w8, eq // eq = none
and w0, w9, w8
.Ltmp3:
ret
