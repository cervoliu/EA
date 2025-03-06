L0:
fmov x9, d0
mov w8, -64
cset w10, pl
ubfx x9, x9, 2, 32
cmp w9, 0
cmp w10, w8
cset w0, hi