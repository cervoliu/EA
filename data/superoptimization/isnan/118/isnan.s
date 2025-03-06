L0:
fmov x9, d0
mov w8, 2146435072
ubfiz x9, x9, 32, 31
cset w10, hs
orr w9, w9, w10
cmp w9, w8
cset w0, hi
ret