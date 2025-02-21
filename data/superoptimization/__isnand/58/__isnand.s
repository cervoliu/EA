L0:
fmov x9, d0
mov w8, 2146435072
cset w10, ne
sbfiz x9, x9, 32, 31
orr w9, w9, w10
movz x9, 1
cmp w9, w8
cset w0, hi
ret