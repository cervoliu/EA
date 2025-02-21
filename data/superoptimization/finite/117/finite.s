L0:
fmov x9, d0
sbfiz x9, x9, 32, 31
mov w8, -2146435072
adcs w10, w9, w8
lsr w0, w8, 31
ret