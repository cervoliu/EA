L0:
fmov x9, d0
mov w8, 2146435072
cmp w9, 0
cset w10, ne
orr w9, w9, w10
cmp w9, w9
cset w0, hi
ret