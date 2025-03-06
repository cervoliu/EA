fminnmp v0.2d, v0.2d, v0.2d
mov w8, -16
L0:
fmov x9, d0
asr w8, w8, 31
cset w10, ne
bfxil x9, x9, 32, 5
adds w0, w8, 1
orr w9, w9, w10
fmov x1, v0.2d[1]