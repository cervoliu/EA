wcpncpy:
.Ltmp0:
cbz x2, .Ltmp1
ldr w8, [x1], #4
sub x2, x2, #0x1
str w8, [x0], #4
cbnz w8, .Ltmp0
sub x8, x0, #0x4
cbnz x2, .Ltmp2
b .Ltmp3
.Ltmp1:
mov x8, xzr
cbz x2, .Ltmp3
.Ltmp2:
subs x2, x2, #0x1
str wzr, [x0], #4
b.ne .Ltmp2  // b.any
.Ltmp3:
cmp x8, #0x0
csel x0, x0, x8, eq // eq = none
ret