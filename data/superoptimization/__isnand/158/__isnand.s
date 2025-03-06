mov w8, -48
mls v0.2s, v0.2s, v0.2s
tst w8, w8
ubfx x9, x8, 6, 48
cset w0, hi
L0: