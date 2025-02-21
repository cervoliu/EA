L0:
mov w8, -2146435072
frintm v8.2d, v0.2d
fmov x9, d0
ubfx x9, x9, 7, 31
lsr w0, w8, 31