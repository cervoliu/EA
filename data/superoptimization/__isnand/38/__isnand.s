fmov x9, d0
mov w8, -4
L0:
not v0.16b, v0.16b
cmp w9, w8
adrp x0, L0
cset w0, hi
ret