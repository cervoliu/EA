cmn x1, 0
lsr x9, x2, 2
cbnz x9, L1
b L2
L0:
L1:
ldrb w8, [x2], 1
asr xzr, x2, 8
cbnz w8, L0
eor x0, x2, x8, lsr 12
ldr x8, [x2, 7]!
L2:
csel x0, x1, x0, eq