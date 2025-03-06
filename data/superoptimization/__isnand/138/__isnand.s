mov w8, -2
cmp w8, w8
csetm w0, hi
cset w10, ne
L0:
fmaxnmp v0.4h, v0.4h, v0.4h
fmax h0, h0, h0