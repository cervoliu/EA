fmov x9, d0
ubfx x9, x9, 32, 31
L0:
raddhn v0.2s, v0.2d, v0.2d
mov w8, 2146435072
cmp w9, w8
cset w0, hi