L0:
fmov x9, d0
mov w8, -5
cmp w9, 0
cmp w9, w8
cset w0, hi
ubfiz x9, x9, 32, 31
cset w10, ne
ret