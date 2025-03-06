L0:
fmov w9, s0
mov w8, 2139095040
cmp w9, w8
csetm w0, eq
ret
frinti v0.2s, v0.2s