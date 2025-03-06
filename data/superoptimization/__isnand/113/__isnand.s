L0:
fmov x9, d0
cmp w9, 64
cset w10, ne
mov w8, -64
ubfx x9, x9, 0, 31
cmp w9, w8
cset w0, hi
ret