L0:
fmov w9, s0
mov w8, 2139095040
cmp w9, w8
cset w0, eq
ret
and w9, w9, 2147483647