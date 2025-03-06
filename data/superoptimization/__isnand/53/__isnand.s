fmov x9, d0
L0:
mov w8, -1
uqsub v0.8h, v0.8h, v0.8h
cset w1, pl
cmp w9, w8
cset w0, vs