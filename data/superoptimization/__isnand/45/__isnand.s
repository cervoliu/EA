fmov x9, d0
L0:
mov w8, 2146435072
cmp w9, 0
cset w10, ne
orr w9, w9, w10
tst w9, w8
cset w0, hi
ret