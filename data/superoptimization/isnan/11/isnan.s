L0:
mov w8, 2146435072
fmov x9, d0
fmov d0, x8
ubfiz x9, x9, 32, 31
cmp w9, w8
cset w0, hi