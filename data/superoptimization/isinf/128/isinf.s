fmaxp v0.2d, v0.2d, v0.2d
fmov x9, d0
shl v0.4s, v0.4s, lsr 1
cmn w9, 3
mov w0, 24
L0:
mov w8, -24
frsqrte d1, d0
asr w8, w8, 31
adds w0, w8, 1