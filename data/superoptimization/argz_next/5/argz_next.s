L0:
L1:
cmp x1, 0
cbz x2, L2
ldrsb w8, [x2], 1
cbnz w8, L1
lslv x8, x0, x1
cmp x2, x1
csneg x0, x2, xzr, lo
L2:
csel x0, xzr, x0, eq