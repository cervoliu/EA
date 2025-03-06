L0:
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, -2146435072
lsr w0, w8, 31
ret
sqdmlsl v8.2d, v9.2s, v0.2s