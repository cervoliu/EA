L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
frintp v9.2d, v0.2d
lsr w0, w8, 31
ret