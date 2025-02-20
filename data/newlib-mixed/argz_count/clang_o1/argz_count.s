argz_count:
mov x8, xzr
cbz x1, .Ltmp1
.Ltmp0:
ldrb w9, [x0], #1
cmp w9, #0x0
cinc x8, x8, eq // eq = none
subs x1, x1, #0x1
b.ne .Ltmp0  // b.any
.Ltmp1:
mov x0, x8
ret