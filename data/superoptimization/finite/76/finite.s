fmov x9, d0
L0:
mov w8, -2146435072
ubfx x9, x9, 32, 24
orr w2, w9, w8
lsr w0, w8, 31
ret