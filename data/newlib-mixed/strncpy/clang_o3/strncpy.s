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
b .Ltmp12
.Ltmp3:
mov x8, x0
cbz x2, .Ltmp12
.Ltmp4:
ldrb w10, [x1], #1
sub x9, x2, #0x1
strb w10, [x8], #1
cbz w10, .Ltmp5
cmp x2, #0x1
mov x2, x9
b.ne .Ltmp4  // b.any
.Ltmp5:
cbz x9, .Ltmp12
cmp x9, #0x8
b.cc .Ltmp11  // b.lo, b.ul, b.last
cmp x9, #0x20
b.cs .Ltmp6  // b.hs, b.nlast
mov x10, xzr
b .Ltmp8
.Ltmp6:
and x10, x9, #0xffffffffffffffe0
add x11, x8, #0x10
movi v0.2d, #0x0
mov x12, x10
.Ltmp7:
stp q0, q0, [x11, #-16]
add x11, x11, #0x20
subs x12, x12, #0x20
b.ne .Ltmp7  // b.any
cmp x9, x10
b.eq .Ltmp12  // b.none
tst x9, #0x18
b.eq .Ltmp10  // b.none
.Ltmp8:
and x11, x9, #0xfffffffffffffff8
and x12, x9, #0x7
movi v0.2d, #0x0
add x13, x8, x11
add x8, x8, x10
sub x10, x10, x11
.Ltmp9:
adds x10, x10, #0x8
str d0, [x8], #8
b.ne .Ltmp9  // b.any
cmp x9, x11
mov x8, x13
mov x9, x12
b.ne .Ltmp11  // b.any
b .Ltmp12
.Ltmp10:
and x9, x9, #0x1f
add x8, x8, x10
.Ltmp11:
subs x9, x9, #0x1
strb wzr, [x8], #1
b.ne .Ltmp11  // b.any
.Ltmp12:
ret
