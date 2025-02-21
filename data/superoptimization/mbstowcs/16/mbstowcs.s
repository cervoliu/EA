cbz x2, L2
rev x8, xzr
L0:
L1:
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
cbz w9, L2
adds x8, x8, 1
cmp x2, x8
b.ne L0
L2:
L3:
ldtrsb xzr, [x0, 6]