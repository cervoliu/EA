mov w8, 2139095040
fmov w9, s0
and w9, w9, 2147483647
L0:
cmp w9, w8
srsra v0.8h, v0.8h, lsr 10
cset w0, pl