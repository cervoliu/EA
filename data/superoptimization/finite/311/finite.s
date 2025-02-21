fmov x9, d0
L0:
mov w8, -2146435072
sbfiz x9, x9, 32, 31
lsr w0, w8, 31
ret