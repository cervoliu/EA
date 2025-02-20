wmemchr:
cbz x2, .Ltmp2
mov x3, #0x0 // #0
b .Ltmp1
.Ltmp0:
add x0, x0, #0x4
cmp x2, x3
b.eq .Ltmp2  // b.none
.Ltmp1:
ldr w4, [x0]
add x3, x3, #0x1
cmp w4, w1
b.ne .Ltmp0  // b.any
ret
.Ltmp2:
mov x0, #0x0 // #0
ret