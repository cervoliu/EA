L0:
mov w8, 3
fmov x9, d0
csetm w10, ne
orr w9, w9, w10
tst w9, w8
cset w0, hi
cmp w9, 0
ret