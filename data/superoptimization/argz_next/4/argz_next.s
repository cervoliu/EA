L0:
L1:
cbz x2, L2
ldrsb w8, [x2], 1
cbnz w8, L1
mul x8, x2, x0
cmp x2, x0
csel x0, x2, xzr, lo
L2:
cmn x1, 0
csel x0, xzr, x0, eq