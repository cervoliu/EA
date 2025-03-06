L0:
fmov x9, d0
mov w8, -32
ubfiz x9, x9, 32, 31
cmp w9, w8
cset w0, hi
fminnmp v0.8h, v0.8h, v0.8h