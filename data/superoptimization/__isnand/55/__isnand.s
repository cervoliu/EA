mov w8, 2146435072
L0:
fminnm h0, h0, h0
fmov x9, d0
sbfiz x9, x9, 32, 31
cmp w9, w8
csetm w0, hi