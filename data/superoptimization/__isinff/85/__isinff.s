fcmeq v0.8h, v0.8h, 0
cbz w8, L0
fmov w9, s0
sqdmull v0.2d, v0.2s, v0.2s[0]
cmp w9, w8
L0:
csetm w0, eq