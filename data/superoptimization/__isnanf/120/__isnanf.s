L0:
fmov w9, s0
ands w9, w9, 2147483647
mov w8, 2139095040
cset w0, hi
ret