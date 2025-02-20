__hi0bits:
cmp w0, #0x10, lsl #12
lsl w9, w0, #16
csel w9, w9, w0, cc // cc = lo, ul, last
cset w10, cc // cc = lo, ul, last
lsr w12, w9, #24
mov w8, #0x8 // #8
cmp w12, #0x0
lsl w12, w9, #8
csel w9, w12, w9, eq // eq = none
lsl w11, w10, #4
bfi w8, w10, #4, #1
lsr w10, w9, #28
csel w8, w8, w11, eq // eq = none
lsl w11, w9, #4
cmp w10, #0x0
orr w10, w8, #0x4
csel w9, w11, w9, eq // eq = none
csel w10, w10, w8, eq // eq = none
lsr w8, w9, #30
lsl w11, w9, #2
cmp w8, #0x0
orr w12, w10, #0x2
csel w8, w11, w9, eq // eq = none
csel w0, w12, w10, eq // eq = none
tbnz w8, #31, .Ltmp1
tbnz w8, #30, .Ltmp0
mov w0, #0x20 // #32
ret
.Ltmp0:
add w0, w0, #0x1
.Ltmp1:
ret
