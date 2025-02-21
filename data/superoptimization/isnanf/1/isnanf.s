L0:
mov w8, 2139095040
fmov w9, s0
and w9, w9, 2147483647
cmp w9, w8
cset w0, pl
ret