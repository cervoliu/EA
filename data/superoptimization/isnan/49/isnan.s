mov w8, -32
fmov x9, d0
sbfiz x9, x9, 32, 31
L0:
uxtl2 v0.2d, v0.4s
cmp w9, w8
cset w0, hi