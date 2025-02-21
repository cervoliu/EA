L0:
fmov w9, s0
mov w8, 2139095040
cmp w9, w8
and w9, w9, 2147483647
cset w0, eq
ret