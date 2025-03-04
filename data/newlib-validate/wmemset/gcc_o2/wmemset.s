wmemset:
cbz x2, .Ltmp1
mov x3, #0x0 // #0
.Ltmp0:
str w1, [x0, x3, lsl #2]
add x3, x3, #0x1
cmp x2, x3
b.ne .Ltmp0  // b.any
.Ltmp1:
ret
