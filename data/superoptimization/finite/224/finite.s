L0:
mov w8, -2146435072
fmov x9, d0
ubfx x9, x9, 32, 16
ins v0.16b[7], v0.16b[13]
lsr w0, w8, 31
ret