fmov x9, d0
ubfx x9, x9, 32, 2
umlsl v0.2d, v0.2s, v0.2s[0]
L0:
mov w8, 2146435072
cmp w9, w8
cset w0, hi
fabs s0, s0