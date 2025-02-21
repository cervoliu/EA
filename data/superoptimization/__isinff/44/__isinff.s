mov w8, 16
L0:
srshr v0.8b, v0.8b, lsr 4
fmov w9, s0
cmp w9, w8
cset w0, eq