__lo0bits:
mov x2, x0
ldr w1, [x0]
tst x1, #0x7
b.eq .Ltmp1  // b.none
mov w0, #0x0 // #0
tbnz w1, #0, .Ltmp7
tbz w1, #1, .Ltmp0
lsr w1, w1, #1
str w1, [x2]
mov w0, #0x1 // #1
b .Ltmp7
.Ltmp0:
lsr w1, w1, #2
str w1, [x2]
mov w0, #0x2 // #2
b .Ltmp7
.Ltmp1:
mov w0, #0x0 // #0
tst w1, #0xffff
b.ne .Ltmp2  // b.any
lsr w1, w1, #16
mov w0, #0x10 // #16
.Ltmp2:
tst w1, #0xff
b.ne .Ltmp3  // b.any
add w0, w0, #0x8
lsr w1, w1, #8
.Ltmp3:
tst x1, #0xf
b.ne .Ltmp4  // b.any
add w0, w0, #0x4
lsr w1, w1, #4
.Ltmp4:
tst x1, #0x3
b.ne .Ltmp5  // b.any
add w0, w0, #0x2
lsr w1, w1, #2
.Ltmp5:
tbnz w1, #0, .Ltmp6
add w0, w0, #0x1
lsr w1, w1, #1
cbz w1, .Ltmp8
.Ltmp6:
str w1, [x2]
.Ltmp7:
ret
.Ltmp8:
mov w0, #0x20 // #32
b .Ltmp7