fmov x9, d0
smin v0.4h, v0.4h, v0.4h
mov w8, -6
L0:
cmp w9, w8
csetm w0, hi