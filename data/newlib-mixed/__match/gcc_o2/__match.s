__match:
ldr x3, [x0]
mov x7, x0
b .Ltmp1
.Ltmp0:
ldrb w2, [x3]
sub w6, w2, #0x41
add w5, w2, #0x20
cmp w6, #0x1a
csel w2, w5, w2, cc // cc = lo, ul, last
cmp w2, w4
b.ne .Ltmp2  // b.any
.Ltmp1:
ldrb w4, [x1], #1
add x3, x3, #0x1
cbnz w4, .Ltmp0
mov w0, #0x1 // #1
str x3, [x7]
ret
.Ltmp2:
mov w0, #0x0 // #0
ret