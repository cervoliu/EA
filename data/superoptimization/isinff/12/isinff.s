L0:
fmov w9, s0
eor w0, w9, 2147483647
cmp w0, w9
csetm w0, eq