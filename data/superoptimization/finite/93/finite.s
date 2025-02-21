mov w8, -2146435072
L0:
fmov x9, d0
lsr w0, w8, 31
add w8, w9, w8
sbfiz x9, x9, 32, 31
ret