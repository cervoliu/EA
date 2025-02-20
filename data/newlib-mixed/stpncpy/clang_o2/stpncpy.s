stpncpy:
cmp x2, #0x8
b.cc .Ltmp1  // b.lo, b.ul, b.last
orr w8, w1, w0
and x8, x8, #0x7
cbnz x8, .Ltmp1
mov x8, #0xfefefefefefefefe // #-72340172838076674
movk x8, #0xfeff
.Ltmp0:
ldr x9, [x1]
add x10, x9, x8
bic x10, x10, x9
tst x10, #0x8080808080808080
b.ne .Ltmp1  // b.any
sub x2, x2, #0x8
add x1, x1, #0x8
cmp x2, #0x7
str x9, [x0], #8
b.hi .Ltmp0  // b.pmore
.Ltmp1:
mov x10, xzr
mov x13, x2
.Ltmp2:
cmp x2, x10
b.eq .Ltmp5  // b.none
ldrb w8, [x1, x10]
sub x13, x13, #0x1
strb w8, [x0, x10]
add x10, x10, #0x1
cbnz w8, .Ltmp2
add x9, x0, x10
subs x12, x2, x10
sub x8, x9, #0x1
b.eq .Ltmp6  // b.none
mov x11, x12
cmp x12, #0x20
b.cc .Ltmp4  // b.lo, b.ul, b.last
and x9, x13, #0xffffffffffffffe0
add x10, x0, x10
movi v0.2d, #0x0
mov x15, xzr
and x14, x12, #0xffffffffffffffe0
and x11, x12, #0x1f
add x9, x10, x9
.Ltmp3:
add x13, x10, x15
str q0, [x10, x15]
add x15, x15, #0x20
cmp x14, x15
str q0, [x13, #16]
b.ne .Ltmp3  // b.any
cmp x12, x14
b.eq .Ltmp6  // b.none
.Ltmp4:
subs x11, x11, #0x1
strb wzr, [x9], #1
b.ne .Ltmp4  // b.any
b .Ltmp6
.Ltmp5:
mov x8, xzr
add x9, x0, x10
.Ltmp6:
cmp x8, #0x0
csel x0, x9, x8, eq // eq = none
ret