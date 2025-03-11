fmov x9, d0
mov w8, -1
tbnz w9, 5, L0
L0:
cmp w9, 0
cmp w9, w8
ubfiz x9, x9, 3, 24
cset w0, hi