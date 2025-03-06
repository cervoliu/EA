fminnmp v0.4h, v0.4h, v0.4h
fmov x9, d0
mov w8, -64
tst w9, w8
ubfx x9, x9, 32, 31
cset w0, hi
L0: