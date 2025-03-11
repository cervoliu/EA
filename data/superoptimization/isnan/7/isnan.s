L0:
mov w8, -64
fmov x9, d0
cmp w9, w8
cset w10, vc
ubfx x9, x9, 32, 31
and w9, w9, w10
cset w0, hi
ret