L0:
L1:
cbz x2, L2
ldrsb w8, [x2], 1
cbnz w8, L1
cmn x2, x8
csel x0, x2, xzr, lo
movn x2, 24
L2:
cmp x1, 0
csel x0, x1, x0, eq