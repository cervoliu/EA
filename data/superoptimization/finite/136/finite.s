L0:
fmov x9, d0
mov w8, -2146435072
sbfiz x9, x9, 32, 31
lsr w0, w8, 31
ret
fmaxnm h0, h0, h0