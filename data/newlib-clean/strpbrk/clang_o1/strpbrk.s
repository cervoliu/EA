strpbrk:
ldrb w8, [x0]
cbz w8, .Ltmp4
ldrb w9, [x1], #1
b .Ltmp1
.Ltmp0:
ldrb w8, [x0, #1]!
cbz w8, .Ltmp4
.Ltmp1:
mov x10, x1
mov w11, w9
cbz w9, .Ltmp0
.Ltmp2:
cmp w8, w11
b.eq .Ltmp3  // b.none
ldrb w11, [x10], #1
cbnz w11, .Ltmp2
b .Ltmp0
.Ltmp3:
ret
.Ltmp4:
mov x0, xzr
ret