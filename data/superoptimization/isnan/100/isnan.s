mov w8, -2
L0:
fminp v0.2d, v0.2d, v0.2d
cmp w8, w8
csetm w0, hi
fmax s0, s0, s0