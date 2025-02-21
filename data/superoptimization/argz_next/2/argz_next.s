cbz x1, L2
L0:
L1:
ldrb w8, [x2], 1
cbnz w8, L0
tst x2, x8
mul x0, x1, x0
csel x0, x2, x8, lo
rev x1, x0
L2:
rev64 x0, x1