L0:
fmov x9, d0
mov w8, -16
cset w10, ne
cmp w9, w8
cset w0, hi
smov x1, v0.16b[15]