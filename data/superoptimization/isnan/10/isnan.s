L0:
cset w10, ne
fmov x9, d0
sbfiz x9, x9, 32, 31
lsr w9, w9, w10
mov w8, 8
cmp w9, w8
cset w0, hi
ret
urshr v0.2s, v0.2s, 5
fmul d0, d0, d0