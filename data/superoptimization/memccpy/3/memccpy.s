L0:
cmp x3, 8
b.lo L2
orr w8, w1, w0
tst x8, 7
b.ne L2
and w8, w2, 255
lsl x9, x8, 8
mov w10, w9
mov x11, x9
bfi w10, w8, 16, 8
bfxil w10, w2, 0, 8
bfi x11, x10, 16, 48
orr x10, x11, x8
bfi x9, x10, 16, 48
orr x9, x9, x8
bfi x8, x9, 8, 56
mov x9, -72340172838076674
movk x9, 65279
L1:
ldr x10, [x1]
eor x11, x10, x8
add x12, x11, x9
bic x11, x12, x11
tst x11, -9187201950435737472
b.ne L2
add x1, x1, 8
sub x3, x3, 8
cmp x3, 7
str x10, [x0], 8
L2:
cbz x3, L3
ldrb w8, [x1], 1
sub x3, x3, 1
cmp w8, w2, uxtb 0
strb w8, [x0], 1
b.ne L2
ret
L3:
mov x0, xzr
ret