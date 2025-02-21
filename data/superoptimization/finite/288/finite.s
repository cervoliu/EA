L0:
mov w8, -2146435072
fmov x9, d0
ubfx x9, x9, 0, 31
lsr w0, w8, 31
add w8, w9, w8
rev32 w1, w0