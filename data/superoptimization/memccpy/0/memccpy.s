memccpy:
cmp x3, #0x8
b.cc .Ltmp1  // b.lo, b.ul, b.last
orr w8, w1, w0
tst x8, #0x7
b.ne .Ltmp1  // b.any
and w8, w2, #0xff
lsl x9, x8, #8
mov w10, w9
mov x11, x9
bfi w10, w8, #16, #8
bfxil w10, w2, #0, #8
bfi x11, x10, #16, #48
orr x10, x11, x8
bfi x9, x10, #16, #48
orr x9, x9, x8
bfi x8, x9, #8, #56
mov x9, #0xfefefefefefefefe // #-72340172838076674
movk x9, #0xfeff
.Ltmp0:
ldr x10, [x1]
eor x11, x10, x8
add x12, x11, x9
bic x11, x12, x11
tst x11, #0x8080808080808080
b.ne .Ltmp1  // b.any
add x1, x1, #0x8
sub x3, x3, #0x8
cmp x3, #0x7
str x10, [x0], #8
b.hi .Ltmp0  // b.pmore
.Ltmp1:
cbz x3, .Ltmp2
ldrb w8, [x1], #1
sub x3, x3, #0x1
cmp w8, w2, uxtb
strb w8, [x0], #1
b.ne .Ltmp1  // b.any
ret
.Ltmp2:
mov x0, xzr
ret