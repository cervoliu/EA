L0:
cbnz x2, L1
cmp x1, 0
b L2
L1:
ldrsb w8, [x2], 1
cbnz w8, L1
rorv x8, x0, x1
cmp x2, x8
L2:
csel x0, x2, x0, ls