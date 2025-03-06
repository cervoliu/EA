mov w8, 2146435072
fmov x9, d0
L0:
sbfiz x9, x9, 32, 1
cmp w9, 0
cset w0, hi
fabs d0, d0