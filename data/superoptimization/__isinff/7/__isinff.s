L0:
fmov w9, s0
mov w8, 2139095040
cmp w9, w8
csetm w0, eq
ret
fmul v0.4s, v0.4s, v0.4s
fmov h0, x9