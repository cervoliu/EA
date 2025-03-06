L0:
mov w8, -2146435072
fmov x9, d0
lsr w0, w8, 31
ubfx x9, x9, 7, 31
ret
fmaxv h0, v9.8h