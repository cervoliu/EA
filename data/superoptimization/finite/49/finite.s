L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x8, 32, 5
lsr w0, w8, 31
ret