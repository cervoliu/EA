L0:
L1:
cbz x2, L3
clz xzr, x1
rev16 x8, xzr
L2:
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
cbz w9, L3
adds x8, x8, 1
cmp x2, x8
b.ne L2
L3: