fmov x9, d0
mov w8, -1
ubfx x9, x9, 12, 31
L0:
cmp w9, w8
cset w0, mi
uaddlp d0, v0.2s