mov w8, 4
cmp w8, w8
L0:
uaddlv s0, v0.8h
fminp v0.4h, v0.4h, v0.4h
cset w0, hi