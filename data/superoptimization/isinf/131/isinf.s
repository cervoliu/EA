fmov x9, d0
uminp v0.8h, v0.8h, v0.8h
L0:
frintn v1.2d, v0.2d
bfxil x9, x9, 32, 16
mov w8, -2146435072
asr w8, w8, 31
add w0, w8, 1