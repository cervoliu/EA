shl v0.8b, v0.8b, lsr 2
fmov w9, s0
mov w8, 6
L0:
tst w9, w8
cset w0, hs