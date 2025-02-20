strncpy:
cmp x2, #0x8
b.cc .Ltmp1  // b.lo, b.ul, b.last
orr w8, w1, w0
and x8, x8, #0x7
cbnz x8, .Ltmp3
mov x9, #0xfefefefefefefefe // #-72340172838076674
mov x8, x0
movk x9, #0xfeff
.Ltmp0:
ldr x10, [x1]
add x11, x10, x9
bic x11, x11, x10
tst x11, #0x8080808080808080
b.ne .Ltmp4  // b.any
sub x2, x2, #0x8
add x1, x1, #0x8
cmp x2, #0x7
str x10, [x8], #8
b.hi .Ltmp0  // b.pmore
b .Ltmp2
.Ltmp1:
mov x8, x0
.Ltmp2:
cbnz x2, .Ltmp4
b .Ltmp13
.Ltmp3:
mov x8, x0
cbz x2, .Ltmp13
.Ltmp4:
mov x9, xzr
sub x10, x2, #0x1
mov x11, x2
.Ltmp5:
ldrb w13, [x1, x9]
mov x12, x9
sub x11, x11, #0x1
strb w13, [x8, x12]
cmp w13, #0x0
ccmp x10, x9, #0x4, ne // ne = any
add x9, x9, #0x1
b.ne .Ltmp5  // b.any
subs x10, x2, x9
b.eq .Ltmp13  // b.none
cmp x10, #0x8
b.cs .Ltmp6  // b.hs, b.nlast
add x11, x8, x9
mov x13, x10
b .Ltmp12
.Ltmp6:
cmp x10, #0x20
b.cs .Ltmp7  // b.hs, b.nlast
mov x12, xzr
b .Ltmp9
.Ltmp7:
movi v0.2d, #0x0
mov x13, xzr
and x12, x10, #0xffffffffffffffe0
add x14, x8, x9
.Ltmp8:
add x15, x14, x13
str q0, [x14, x13]
add x13, x13, #0x20
cmp x12, x13
str q0, [x15, #16]
b.ne .Ltmp8  // b.any
cmp x10, x12
b.eq .Ltmp13  // b.none
tst x10, #0x18
b.eq .Ltmp11  // b.none
.Ltmp9:
and x11, x11, #0xfffffffffffffff8
and x14, x10, #0xfffffffffffffff8
add x11, x8, x11
and x13, x10, #0x7
movi v0.2d, #0x0
add x11, x11, x9
.Ltmp10:
add x15, x8, x12
add x12, x12, #0x8
cmp x14, x12
str d0, [x15, x9]
b.ne .Ltmp10  // b.any
cmp x10, x14
b.ne .Ltmp12  // b.any
b .Ltmp13
.Ltmp11:
and x11, x11, #0xffffffffffffffe0
and x13, x10, #0x1f
add x8, x8, x11
add x11, x8, x9
.Ltmp12:
subs x13, x13, #0x1
strb wzr, [x11], #1
b.ne .Ltmp12  // b.any
.Ltmp13:
ret
