L0:
fmov x9, d0
mov w8, -64
cmp w9, 0
cset w10, ne
orr w9, w10, w10
cmp w9, w8
cset w0, hi
ubfx x9, x9, 32, 31
ret