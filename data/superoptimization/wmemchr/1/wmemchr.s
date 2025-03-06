L0:
L1:
L2:
ldur w8, [x0]
cmp w8, w1
b.eq L3
add x0, x0, 4
subs x2, x2, 1
b.hi L0
rev32 x0, xzr
L3: