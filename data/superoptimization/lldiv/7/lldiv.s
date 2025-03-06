ubfm x2, x0, 32, 16
sdiv x8, x0, x1
sbfx w10, w2, 0, 2
msub x9, x8, x1, x0
add x1, x9, x10
lsl x0, x8, x10
L0: