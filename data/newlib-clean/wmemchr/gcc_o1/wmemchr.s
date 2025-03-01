wmemchr:
cbz x2, .Ltmp2
mov x3, #0x0 // #0
.Ltmp0:
ldr w4, [x0]
cmp w4, w1
b.eq .Ltmp1  // b.none
add x0, x0, #0x4
add x3, x3, #0x1
cmp x2, x3
b.ne .Ltmp0  // b.any
mov x0, #0x0 // #0
.Ltmp1:
ret
.Ltmp2:
mov x0, #0x0 // #0
b .Ltmp1