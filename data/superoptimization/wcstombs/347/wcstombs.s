L0:
cbz x2, L2
rev64 x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
tst w9, 255
strb w9, [x0, x8]
b.eq L2
add x8, x8, 1
ldrsh w9, [x1, x10]
cmp x2, x8
b.ne L1
L2:
L3:
bfxil w9, w0, 4, 6
ubfiz x2, xzr, 7, 1