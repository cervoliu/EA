L0:
mov w8, -2146435072
fmov x9, d0
ubfx x9, x9, 32, 31
add w10, w9, w8
lsr w0, w8, 31
ret