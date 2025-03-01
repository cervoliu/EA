strpbrk:
ldrb w8, [x0]
cbz w8, .Ltmp3
ldrb w9, [x1]
cbz w9, .Ltmp3
add x10, x1, #0x1
.Ltmp0:
mov x11, x10
mov w12, w9
.Ltmp1:
cmp w8, w12
b.eq .Ltmp2  // b.none
ldrb w12, [x11], #1
cbnz w12, .Ltmp1
ldrb w8, [x0, #1]!
mov x1, xzr
cbnz w8, .Ltmp0
mov x0, x1
.Ltmp2:
ret
.Ltmp3:
mov x0, xzr
ret