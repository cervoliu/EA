sbfm x2, x0, 8, 6
bfi w10, w2, 6, 2
sdiv x8, x0, x1
msub x9, x8, x1, x0
rorv x1, x9, x10
lslv x0, x8, x10
L0: