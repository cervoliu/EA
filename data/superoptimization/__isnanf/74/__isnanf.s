L0:
mov w8, 2139095040
fmov w9, s0
ands w9, w9, 2147483647
cls w9, w8
cset w0, hi
ret