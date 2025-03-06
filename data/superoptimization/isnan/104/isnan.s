mov w8, -1
sabd v0.8b, v0.8b, v0.8b
fmov x9, d0
sbfiz x2, x9, 10, 1
cmp w9, w8
L0:
cset w0, hi