L0:
fmov x9, d0
mov w8, -3
cmp w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
negs w9, w8
cset w0, hi
ret