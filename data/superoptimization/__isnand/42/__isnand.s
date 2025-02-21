mov w8, -2
L0:
fmov x9, d0
pmull2 v0.8h, v0.16b, v0.16b
cmp w9, w8
csetm w0, hi