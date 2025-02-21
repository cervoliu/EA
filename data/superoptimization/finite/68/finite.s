L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
movn w10, 31, 16
lsr w0, w8, 31
ret