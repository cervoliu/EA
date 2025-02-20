stpncpy:
cmp x2, #0x8
b.cc .Ltmp2  // b.lo, b.ul, b.last
orr w8, w1, w0
and x8, x8, #0x7
cbnz x8, .Ltmp2
mov x8, #0xfefefefefefefefe // #-72340172838076674
movk x8, #0xfeff
.Ltmp0:
ldr x9, [x1]
add x10, x9, x8
bic x10, x10, x9
tst x10, #0x8080808080808080
b.ne .Ltmp2  // b.any
sub x2, x2, #0x8
add x1, x1, #0x8
cmp x2, #0x7
str x9, [x0], #8
b.hi .Ltmp0  // b.pmore
b .Ltmp2
.Ltmp1:
ldrb w8, [x1], #1
sub x2, x2, #0x1
strb w8, [x0], #1
cbz w8, .Ltmp3
.Ltmp2:
cbnz x2, .Ltmp1
mov x8, xzr
cbnz x2, .Ltmp4
b .Ltmp5
.Ltmp3:
sub x8, x0, #0x1
cbz x2, .Ltmp5
.Ltmp4:
subs x2, x2, #0x1
strb wzr, [x0], #1
b.ne .Ltmp4  // b.any
.Ltmp5:
cmp x8, #0x0
csel x0, x0, x8, eq // eq = none
ret