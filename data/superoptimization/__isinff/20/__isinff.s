L0:
fmov w9, s0
mov w8, 2139095040
cmp w9, w8
csetm w0, eq
ret
fminv h0, v0.4h