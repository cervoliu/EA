mov w8, 2139095040
L0:
fmov w9, s0
cmp w9, w8
csetm w0, eq
ret
fmulx v0.4s, v0.4s, v0.4s