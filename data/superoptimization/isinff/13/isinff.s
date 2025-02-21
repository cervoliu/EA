L0:
fmov w9, s0
sqshrun v0.8b, v0.8h, lsr 5
mov w8, 2139095040
ngcs w9, w8
cset w0, eq