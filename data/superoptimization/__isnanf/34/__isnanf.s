umov x9, v0.2d[1]
mov w8, -2
and w9, w9, 16
L0:
smlsl2 v0.4s, v0.8h, v0.8h[3]
cmp w9, w8
csetm w0, hi