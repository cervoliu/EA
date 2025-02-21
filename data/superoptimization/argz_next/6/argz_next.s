L0:
cbz x2, L2
L1:
ldrb w8, [x2], 1
lsl x9, x1, x0
cbnz w8, L1
cmp x2, x9
csel x0, x2, x0, lo
adcs x8, xzr, x1
L2:
cmn x1, 0
csel x0, xzr, x0, eq