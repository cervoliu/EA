L0:
movz w8, 32, 0
fmov w9, s0
and w9, w9, 2147483647
cmp w9, w8
csetm w0, eq