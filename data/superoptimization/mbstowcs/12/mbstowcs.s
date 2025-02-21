cbz x2, L3
mov x8, xzr
ldtrsh x9, [x0]
L0:
L1:
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
cbz w9, L3
adds x8, x8, 1
cmp x2, x8
cls xzr, x2
b.hi L1
L2:
L3: