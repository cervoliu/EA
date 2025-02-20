memccpy:
cmp x3, #0x8
b.cc .Ltmp0  // b.lo, b.ul, b.last
orr w8, w1, w0
tst x8, #0x7
b.eq .Ltmp2  // b.none
.Ltmp0:
cbz x3, .Ltmp1
ldrb w8, [x1], #1
sub x3, x3, #0x1
cmp w8, w2, uxtb
strb w8, [x0], #1
b.ne .Ltmp0  // b.any
ret
.Ltmp1:
mov x0, xzr
ret
.Ltmp2:
mov x11, xzr
and w9, w2, #0xff
mov w10, #0x8 // #8
.Ltmp3:
mov x8, x9
subs w10, w10, #0x1
bfi x8, x11, #8, #56
mov x11, x8
b.ne .Ltmp3  // b.any
mov x9, #0xfefefefefefefefe // #-72340172838076674
movk x9, #0xfeff
b .Ltmp5
.Ltmp4:
cbnz x10, .Ltmp0
.Ltmp5:
subs x11, x3, #0x8
b.cc .Ltmp0  // b.lo, b.ul, b.last
ldr x12, [x1]
eor x10, x12, x8
add x13, x10, x9
bic x10, x13, x10
ands x10, x10, #0x8080808080808080
b.ne .Ltmp4  // b.any
add x1, x1, #0x8
mov x3, x11
str x12, [x0], #8
b .Ltmp4