L0:
fmov x9, d0
movi v0.2d, 0
mov w8, -5
fadd h0, h0, h0
frintz v0.4s, v0.4s
tst w9, w8
cset w0, hi
bfxil x9, x9, 32, 31