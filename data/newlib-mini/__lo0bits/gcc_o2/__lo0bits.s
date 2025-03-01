__lo0bits:
ldr w1, [x0]
mov x2, x0
tst x1, #0x7
b.eq .Ltmp1  // b.none
mov w0, #0x0 // #0
tbnz w1, #0, .Ltmp0
tbz w1, #1, .Ltmp11
lsr w1, w1, #1
mov w0, #0x1 // #1
str w1, [x2]
.Ltmp0:
ret
.Ltmp1:
tst w1, #0xffff
b.ne .Ltmp6  // b.any
lsr w1, w1, #16
mov w0, #0x10 // #16
tst w1, #0xff
b.ne .Ltmp2  // b.any
lsr w1, w1, #8
mov w0, #0x18 // #24
.Ltmp2:
tst x1, #0xf
b.eq .Ltmp9  // b.none
tst x1, #0x3
b.eq .Ltmp8  // b.none
.Ltmp3:
tbnz w1, #0, .Ltmp4
add w0, w0, #0x1
lsr w1, w1, #1
.Ltmp4:
str w1, [x2]
.Ltmp5:
ret
.Ltmp6:
tst w1, #0xff
b.eq .Ltmp10  // b.none
tst x1, #0xf
b.ne .Ltmp13  // b.any
lsr w1, w1, #4
mov w0, #0x4 // #4
.Ltmp7:
tst x1, #0x3
b.ne .Ltmp3  // b.any
.Ltmp8:
lsr w3, w1, #2
tbz w1, #2, .Ltmp12
mov w1, w3
add w0, w0, #0x2
str w1, [x2]
b .Ltmp5
.Ltmp9:
add w0, w0, #0x4
lsr w1, w1, #4
b .Ltmp7
.Ltmp10:
lsr w1, w1, #8
mov w0, #0x8 // #8
b .Ltmp2
.Ltmp11:
lsr w1, w1, #2
mov w0, #0x2 // #2
str w1, [x2]
ret
.Ltmp12:
lsr w1, w1, #3
cbnz w1, .Ltmp14
mov w0, #0x20 // #32
ret
.Ltmp13:
lsr w1, w1, #3
mov w0, #0x3 // #3
str w1, [x2]
b .Ltmp5
.Ltmp14:
add w0, w0, #0x3
str w1, [x2]
b .Ltmp5