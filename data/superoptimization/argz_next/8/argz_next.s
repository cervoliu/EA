L0:
L1:
csel x0, xzr, x0, hi
cbz x2, L2
ldrsb w8, [x2], 1
cbnz w8, L1
adc x8, x0, x1
cmp x1, x8
csneg x0, x2, xzr, lo
L2:
ldtrsh w9, [x2]