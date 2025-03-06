mov w8, -24
lsr w0, w8, 31
csinv x2, x1, x0, vs
fminnmp v9.2d, v0.2d, v0.2d
L0: