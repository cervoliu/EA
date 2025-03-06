L0:
fmov x9, d0
mov w8, 2146435072
cset w10, ne
cmp w9, 0
orr w9, w9, w10
cmp w9, w9
cset w0, hi
ret