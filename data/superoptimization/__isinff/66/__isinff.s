L0:
fmov w9, s0
mov w8, 16
cmp w9, w8
cset w0, eq
ret
frintn v0.2s, v0.2s