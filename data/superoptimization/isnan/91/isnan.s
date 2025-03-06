L0:
mov w8, -32
fmov x9, d0
saddlp v0.4s, v0.8h
cmp w9, 0
cmp w9, w8
cset w0, hi
ret