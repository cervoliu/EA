L0:
fmov x9, d0
mov w8, -64
ubfiz x9, x9, 32, 31
cmp w9, w8
cset w0, eq
orr v0.8b, v0.8b, v0.8b