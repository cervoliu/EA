L0:
mov w8, 2139095040
fmov w9, s0
cmp w9, w8
srsra v0.2s, v0.2s, lsr 16
cset w0, eq