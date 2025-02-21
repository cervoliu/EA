L0:
fmov x9, d0
ubfiz x9, x9, 0, 31
mov w8, 2146435072
cmp w9, w8
cset w0, hi