ngcs w9, w1
fmov x10, d0
mov w8, 2
pmull2 v0.8h, v0.16b, v0.16b
L0:
cset w0, hi