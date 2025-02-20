__match:
ldr x4, [x0]
.Ltmp0:
ldrb w3, [x1], #1
cbz w3, .Ltmp1
ldrb w2, [x4, #1]!
sub w6, w2, #0x41
add w5, w2, #0x20
cmp w6, #0x1a
csel w2, w5, w2, cc // cc = lo, ul, last
cmp w2, w3
b.eq .Ltmp0  // b.none
mov w0, #0x0 // #0
b .Ltmp2
.Ltmp1:
add x4, x4, #0x1
str x4, [x0]
mov w0, #0x1 // #1
.Ltmp2:
ret
