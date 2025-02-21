fmov x9, d0
mov w8, 7
L0:
cset w10, ne
cmp w9, 0
cmn w9, w8
lsr w9, w9, w10
cset w0, hi
ret