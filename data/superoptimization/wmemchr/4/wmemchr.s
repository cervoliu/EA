L0:
L1:
L2:
ldur x8, [x0]
cmp w8, w2
movn xzr, 5
b.eq L3
ubfm x10, x1, 4, 3
add x0, x0, 4
b.ls L1
bics x0, xzr, x1
L3: