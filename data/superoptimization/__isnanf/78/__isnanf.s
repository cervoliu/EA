L0:
fmov w9, s0
mov w8, 2139095040
and w9, w9, 2147483647
ngcs w9, w8
csetm w0, hi
ret