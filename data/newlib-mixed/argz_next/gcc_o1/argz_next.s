argz_next:
mov x4, x0
cbz x2, .Ltmp3
ldrb w0, [x2]
cbz w0, .Ltmp1
.Ltmp0:
ldrb w3, [x2, #1]!
cbnz w3, .Ltmp0
.Ltmp1:
add x0, x2, #0x1
add x4, x4, x1
cmp x0, x4
csel x0, x0, xzr, cc // cc = lo, ul, last
.Ltmp2:
ret
.Ltmp3:
cmp x1, #0x0
csel x0, x2, x0, eq // eq = none
b .Ltmp2