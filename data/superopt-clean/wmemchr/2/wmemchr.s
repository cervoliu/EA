L0:
L1:
cbz x1, L2
ldtr w8, [x0]
cmp w8, w1
b.eq L3
subs x2, x2, 128
add x0, x0, 4
ldxrh w10, [x0]
b.hi L0
L2:
rev16 x0, xzr
L3: