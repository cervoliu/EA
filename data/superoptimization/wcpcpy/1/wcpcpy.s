L0:
L1:
subs x0, x1, 4
movn w8, 6, 0
ldr w8, [x1], 4
str w8, [x0, 4]!
cbnz w8, L1