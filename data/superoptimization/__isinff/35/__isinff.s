mov w8, 2139095040
fmov w9, s0
eor w9, w9, 2147483647
negs w9, w8
L0:
cset w0, eq