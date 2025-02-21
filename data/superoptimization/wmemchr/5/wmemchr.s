L0:
L1:
cbz x2, L2
ldtr x8, [x0]
ldrsh w10, [x0]
cmp w8, w1
b.eq L3
add x0, x0, 4
sub x2, x2, 1
b L0
L2:
rev16 x0, x2
L3: