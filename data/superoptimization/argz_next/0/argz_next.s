argz_next:
cbz x2, .Ltmp1
.Ltmp0:
ldrb w8, [x2], #1
cbnz w8, .Ltmp0
add x8, x0, x1
cmp x2, x8
csel x0, x2, xzr, cc // cc = lo, ul, last
ret
.Ltmp1:
cmp x1, #0x0
csel x0, xzr, x0, eq // eq = none
ret