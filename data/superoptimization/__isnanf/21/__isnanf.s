L0:
fmov w9, s0
and w9, w9, 2147483647
mov w8, 2139095040
sqdmlal2 v0.2d, v0.4s, v0.4s[3]
cmp w8, w8
cset w0, hi