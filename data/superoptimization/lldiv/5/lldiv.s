sdiv x8, x0, x1
sbfm x2, x0, 24, 3
cmp w10, w2
msub x9, x8, x1, x0
lsl x1, x9, x10
rorv x0, x8, x2
L0: