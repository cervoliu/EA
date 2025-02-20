__fpclassifyd:
fmov x10, d0
ands x9, x10, #0xffffffff
ubfx x8, x10, #32, #31
b.ne .Ltmp0  // b.any
cbnz w8, .Ltmp0
mov w0, #0x2 // #2
ret
.Ltmp0:
sub w11, w8, #0x100, lsl #12
lsr w11, w11, #21
cmp w11, #0x3ff
b.cs .Ltmp1  // b.hs, b.nlast
mov w0, #0x4 // #4
ret
.Ltmp1:
lsr x11, x10, #32
cmp w11, #0x100, lsl #12
b.cs .Ltmp2  // b.hs, b.nlast
mov w0, #0x3 // #3
ret
.Ltmp2:
tbz x10, #63, .Ltmp3
lsr w10, w11, #20
cmp w10, #0x801
b.cs .Ltmp3  // b.hs, b.nlast
mov w0, #0x3 // #3
ret
.Ltmp3:
cmp x9, #0x0
mov w9, #0x7ff00000 // #2146435072
ccmp w8, w9, #0x0, eq // eq = none
cset w0, eq // eq = none
ret