mov w8, -64
fmov x9, d0
L0:
ngcs w9, w8
cset w0, hi
faddp v0.4h, v0.4h, v0.4h