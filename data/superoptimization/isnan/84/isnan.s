L0:
cset w10, ne
fmov x9, d0
sbfiz x9, x9, 32, 31
cmp w9, 0
orr w9, w9, w10
csetm w0, hi
ret