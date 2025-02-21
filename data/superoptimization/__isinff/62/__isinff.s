mov w8, -2
L0:
fmov w9, s0
rev w9, w8
cset w0, eq
bfxil x0, x0, 24, 32