L0:
mov w8, -4
fmov x9, d0
movi v0.2d, -1
cmp w9, w8
cset w10, ne
orr w9, w9, w10
ubfx x9, x9, 32, 31
cset w0, hi
ret