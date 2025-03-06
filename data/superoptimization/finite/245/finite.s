mov w8, -2146435072
L0:
fmov x9, d0
ubfx x9, x9, 32, 31
lsr w0, w8, 31
ret
smaxp v9.8h, v0.8h, v9.8h