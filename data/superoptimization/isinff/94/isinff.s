L0:
fmov w9, s0
mov w8, 2139095040
cmp w9, w8
cset w0, eq
ret
bic v0.4s, 1, lsl 16