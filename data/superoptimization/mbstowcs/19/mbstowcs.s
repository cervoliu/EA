L0:
ldrsb xzr, [x0]
ldaxr w8, [x1]
neg x8, xzr
L1:
L2:
cbz x2, L3
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
cbz w9, L3
adds x8, x8, 1
cmp x2, x8
b.hi L2
L3: