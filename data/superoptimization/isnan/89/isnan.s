mov w2, v0.4s[1]
frintn v0.4h, v0.4h
L0:
ubfx x9, x2, 3, 31
cmp w9, w2
cset w0, hi