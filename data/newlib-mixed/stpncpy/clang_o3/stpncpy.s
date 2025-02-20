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
ldrb w9, [x1], #1
mov x0, x8
sub x2, x2, #0x1
strb w9, [x0], #1
cbz w9, .Ltmp3
.Ltmp2:
mov x8, x0
cbnz x2, .Ltmp1
mov x10, xzr
cmp x10, #0x0
csel x0, x8, x10, eq // eq = none
ret
.Ltmp3:
cbz x2, .Ltmp6
cmp x2, #0x20
b.cc .Ltmp5  // b.lo, b.ul, b.last
and x10, x2, #0xffffffffffffffe0
and x11, x2, #0x1f
movi v0.2d, #0x0
add x9, x0, x10
add x12, x0, #0x10
mov x13, x10
.Ltmp4:
stp q0, q0, [x12, #-16]
add x12, x12, #0x20
subs x13, x13, #0x20
b.ne .Ltmp4  // b.any
cmp x2, x10
mov x2, x11
mov x0, x9
b.ne .Ltmp5  // b.any
mov x10, x8
cmp x10, #0x0
csel x0, x9, x10, eq // eq = none
ret
.Ltmp5:
subs x2, x2, #0x1
strb wzr, [x0], #1
b.ne .Ltmp5  // b.any
.Ltmp6:
mov x10, x8
cmp x10, #0x0
csel x0, x0, x10, eq // eq = none
ret