L0:
fmov x9, d0
mov w8, -64
sbfx x9, x9, 7, 31
lsr w0, w8, 31
ret