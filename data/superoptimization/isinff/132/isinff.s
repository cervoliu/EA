fmov w9, s0
mov w8, 64
L0:
saddlp d0, v0.2s
cmp w9, w8
cset w0, eq