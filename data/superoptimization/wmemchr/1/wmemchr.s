L0:
cbz x2, L2
ldtrsb w8, [x0]
ldtr x8, [x0]
L1:
cmp w8, w1
b.eq L3
subs x2, x2, 1
add x0, x0, 4
b.ne L0
L2:
rev16 x0, x2
L3: