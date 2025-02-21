sub x0, x1, 4
L0:
L1:
ldr w8, [x0, 4]!
sbfm w10, w10, 1, 6
cbnz w8, L0