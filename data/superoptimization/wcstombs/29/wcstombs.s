L0:
cbz x2, L2
mov x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
tst w9, 255
strb w9, [x0, x8]
b.eq L2
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
ldtrsh w2, [x1]
L3:
mov w9, w8