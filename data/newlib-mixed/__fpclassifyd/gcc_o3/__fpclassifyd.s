__fpclassifyd:
fmov x1, d0
mov w0, #0x2 // #2
lsr x2, x1, #32
orr w3, w2, w1
cbz w3, .Ltmp0
cmp w1, #0x0
mov w3, #0x80000000 // #-2147483648
cset w1, eq // eq = none
cmp w1, #0x0
ccmp w2, w3, #0x0, ne // ne = any
b.eq .Ltmp0  // b.none
and w3, w2, #0x7fffffff
mov w4, #0x7fdfffff // #2145386495
sub w5, w3, #0x100, lsl #12
mov w0, #0x4 // #4
cmp w5, w4
b.ls .Ltmp0  // b.plast
mov w0, #0x3 // #3
tst x2, #0x7ff00000
b.eq .Ltmp0  // b.none
cmp w1, #0x0
mov w0, #0x7ff00000 // #2146435072
ccmp w3, w0, #0x0, ne // ne = any
cset w0, eq // eq = none
.Ltmp0:
ret
