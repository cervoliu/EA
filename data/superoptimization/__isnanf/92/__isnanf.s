L0:
fmov w9, s0
and w9, w9, 2147483647
cmp w9, w9
cset w0, hi
ret