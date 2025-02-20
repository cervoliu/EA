wmemset:
cbz x2, .Ltmp1
mov x8, x0
.Ltmp0:
subs x2, x2, #0x1
str w1, [x8], #4
b.ne .Ltmp0  // b.any
.Ltmp1:
ret
