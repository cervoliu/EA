mov w8, -2146435072
L0:
lsr w0, w8, 31
fmov x9, d0
bfi x9, x9, 32, 31
ret