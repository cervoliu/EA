argz_count:
cbz x1, .Ltmp1
mov x2, x0
mov x0, #0x0 // #0
add x3, x2, x1
.Ltmp0:
ldrb w1, [x2], #1
cmp w1, #0x0
cinc x0, x0, eq // eq = none
cmp x3, x2
b.ne .Ltmp0  // b.any
ret
.Ltmp1:
mov x0, #0x0 // #0
ret