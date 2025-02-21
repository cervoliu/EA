fmov x9, d0
mov w8, -2146435072
lsr w0, w8, 31
sbfx x9, x9, 32, 7
L0:
add w8, w9, w8
ret