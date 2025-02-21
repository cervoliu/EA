__lo0bits:
ldr w8, [x0]
tst w8, #0x7
b.eq .Ltmp0  // b.none
tbnz w8, #0, .Ltmp1
lsr w9, w8, #2
mov w10, #0x2 // #2
lsr w11, w8, #1
mov w12, #0x1 // #1
tst w8, #0x2
csel w9, w9, w11, eq // eq = none
csel w8, w10, w12, eq // eq = none
b .Ltmp3
.Ltmp0:
tst w8, #0xffff
lsr w9, w8, #16
cset w10, eq // eq = none
csel w8, w9, w8, eq // eq = none
lsr w9, w8, #8
tst w8, #0xff
mov w11, #0x8 // #8
csel w8, w9, w8, eq // eq = none
lsl w9, w10, #4
bfi w11, w10, #4, #1
csel w9, w11, w9, eq // eq = none
lsr w10, w8, #4
tst w8, #0xf
orr w11, w9, #0x4
csel w8, w10, w8, eq // eq = none
csel w10, w11, w9, eq // eq = none
lsr w9, w8, #2
tst w8, #0x3
orr w11, w10, #0x2
csel w9, w9, w8, eq // eq = none
csel w8, w11, w10, eq // eq = none
tbnz w9, #0, .Ltmp3
cmp w9, #0x2
b.cs .Ltmp2  // b.hs, b.nlast
mov w0, #0x20 // #32
ret
.Ltmp1:
mov w0, wzr
ret
.Ltmp2:
add w8, w8, #0x1
lsr w9, w9, #1
.Ltmp3:
str w9, [x0]
mov w0, w8
ret