__fpclassifyd:
fmov x9, d0
ands x8, x9, #0xffffffff
b.ne .Ltmp0  // b.any
ubfx x10, x9, #32, #31
cbnz w10, .Ltmp0
mov w0, #0x2 // #2
ret
.Ltmp0:
lsr x10, x9, #32
and w11, w10, #0x7fffffff
sub w11, w11, #0x100, lsl #12
lsr w11, w11, #21
cmp w11, #0x3ff
b.cs .Ltmp1  // b.hs, b.nlast
mov w0, #0x4 // #4
ret
.Ltmp1:
cmp w10, #0x100, lsl #12
b.cs .Ltmp2  // b.hs, b.nlast
mov w0, #0x3 // #3
ret
.Ltmp2:
tbz x9, #63, .Ltmp3
lsr w9, w10, #20
cmp w9, #0x801
b.cs .Ltmp3  // b.hs, b.nlast
mov w0, #0x3 // #3
ret
.Ltmp3:
cmp x8, #0x0
and w8, w10, #0x7fffffff
mov w9, #0x7ff00000 // #2146435072
ccmp w8, w9, #0x0, eq // eq = none
cset w0, eq // eq = none
ret