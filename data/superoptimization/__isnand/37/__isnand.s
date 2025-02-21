L0:
fmov x9, d0
cmp w9, 0
cset w10, le
orr w9, w9, w10
ubfx x9, x9, 32, 31
cmp w9, w9
cset w0, hi
ret