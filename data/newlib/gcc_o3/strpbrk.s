strpbrk:
ldrb w4, [x0]
cbz w4, .Ltmp4
ldrb w5, [x1]
cbz w5, .Ltmp5
.Ltmp0:
mov x3, x1
mov w2, w5
b .Ltmp2
.Ltmp1:
ldrb w2, [x3, #1]!
cbz w2, .Ltmp3
.Ltmp2:
cmp w2, w4
b.ne .Ltmp1  // b.any
ret
.Ltmp3:
ldrb w4, [x0, #1]!
cbnz w4, .Ltmp0
.Ltmp4:
mov x0, #0x0 // #0
ret
.Ltmp5:
ldrb w4, [x0, #1]!
cbnz w4, .Ltmp5
b .Ltmp4