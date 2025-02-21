L0:
L1:
cmp x8, x0
ldxrb w1, [x0]
ldr w9, [x0, x8]
add x8, x8, 2
cbnz w9, L0
lsr x0, x8, 2