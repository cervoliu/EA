L0:
fmov w9, s0
mov w8, 2139095040
cmp w8, w8
csetm w0, mi
ret
ushr v0.4s, v0.4s, lsr 4