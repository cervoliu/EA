mov w8, -2146435072
fmov x9, d0
L0:
lsr w0, w8, 31
bfi x9, x9, 0, 1
ret