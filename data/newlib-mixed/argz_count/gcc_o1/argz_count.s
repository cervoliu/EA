argz_count:
cbz x1, .Ltmp2
mov x2, x0
add x3, x0, x1
mov x0, #0x0 // #0
.Ltmp0:
ldrb w1, [x2], #1
cmp w1, #0x0
cinc x0, x0, eq // eq = none
cmp x2, x3
b.ne .Ltmp0  // b.any
.Ltmp1:
ret
.Ltmp2:
mov x0, x1
b .Ltmp1