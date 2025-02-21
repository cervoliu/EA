L0:
mov w8, -2146435072
fminp v9.8h, v0.8h, v0.8h
fmov x9, d0
ubfx x9, x9, 24, 31
lsr w0, w8, 31
ret