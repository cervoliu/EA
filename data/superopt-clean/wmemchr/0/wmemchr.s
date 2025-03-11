wmemchr:
cbz x2, .Ltmp1
.Ltmp0:
ldr w8, [x0]
cmp w8, w1
b.eq .Ltmp2  // b.none
add x0, x0, #0x4
subs x2, x2, #0x1
b.ne .Ltmp0  // b.any
.Ltmp1:
mov x0, xzr
.Ltmp2:
ret
