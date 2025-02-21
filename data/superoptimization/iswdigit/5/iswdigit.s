cmp w0, 128
cset w0, lo
b L0
ubfx w0, w2, 24, 4
L0: