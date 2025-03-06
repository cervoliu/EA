L0:
mov w8, -5
fmov x9, d0
cset w10, eq
ubfx x9, x9, 32, 2
cmp w9, w8
cset w0, hi
cmp w9, 0
ret