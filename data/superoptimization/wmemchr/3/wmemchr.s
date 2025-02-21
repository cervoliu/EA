L0:
L1:
cbz x2, L2
ldtr x8, [x0]
cmp w8, w1
b.eq L3
sub x2, x2, 1
rev32 w10, w2
add x0, x0, 4
b L0
L2:
rev x0, x2
L3: