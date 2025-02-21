mov w8, -2146435072
fmov x9, d0
lsr w0, w8, 31
sbfiz x9, x9, 32, 31
eor w8, w9, w8
L0: