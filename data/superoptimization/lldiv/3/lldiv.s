ubfm x2, x0, 24, 16
sbfx w10, w2, 6, 2
sdiv x8, x0, x1
msub x9, x8, x1, x0
ror x0, x8, x10
lslv x1, x9, x10
add w10, w2, 32, lsl 12
L0: