fmov x9, d0
cset w10, ne
L0:
cmp w10, 0
mov w8, 2146435072
sbfiz x9, x9, 32, 31
cmp w9, w8
cset w0, hi