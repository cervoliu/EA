__hi0bits:
mov w1, w0
mov w0, #0x0 // #0
mov w2, #0xffff // #65535
cmp w1, w2
b.hi .Ltmp0  // b.pmore
lsl w1, w1, #16
mov w0, #0x10 // #16
.Ltmp0:
mov w2, #0xffffff // #16777215
cmp w1, w2
b.hi .Ltmp1  // b.pmore
add w0, w0, #0x8
lsl w1, w1, #8
.Ltmp1:
mov w2, #0xfffffff // #268435455
cmp w1, w2
b.hi .Ltmp2  // b.pmore
add w0, w0, #0x4
lsl w1, w1, #4
.Ltmp2:
mov w2, #0x3fffffff // #1073741823
cmp w1, w2
b.hi .Ltmp3  // b.pmore
add w0, w0, #0x2
lsl w1, w1, #2
.Ltmp3:
tbnz w1, #31, .Ltmp4
tst x1, #0x40000000
mov w1, #0x20 // #32
csinc w0, w1, w0, eq // eq = none
.Ltmp4:
ret
