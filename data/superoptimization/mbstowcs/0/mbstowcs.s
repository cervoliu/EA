mbstowcs:
cbz x2, .Ltmp1
mov x8, xzr
.Ltmp0:
ldrb w9, [x1, x8]
str w9, [x0, x8, lsl #2]
cbz w9, .Ltmp2
add x8, x8, #0x1
cmp x2, x8
b.ne .Ltmp0  // b.any
.Ltmp1:
sxtw x0, w2
ret
.Ltmp2:
mov w2, w8
sxtw x0, w2
ret