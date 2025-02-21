L0:
L1:
ldr w8, [x0]
cmp w8, w1
b.eq L2
ldtrsh wzr, [x0, 2]
add x0, x0, 4
cbnz w8, L1
mov x0, xzr
L2:
sbfm x9, x8, 1, 32