cbz x2, L3
ldtrsh w10, [x0]
negs x8, xzr
L0:
L1:
ldrb w9, [x1, x8]
ldr w10, [x1, 24]
str w9, [x0, x8 lsl 2]
cbz w9, L3
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
L3:
ldrsh xzr, [x0, 32]