mov w8, -32
fmov x9, d0
L0:
ubfx x1, x9, 0, 31
lsr w0, w8, 31
ret