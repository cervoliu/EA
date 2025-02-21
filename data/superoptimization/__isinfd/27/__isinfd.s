sqdmull v0.4s, v0.4h, v0.4h[3]
fminnmp v0.8h, v0.8h, v0.8h
sqrshrn2 v0.8h, v0.4s, lsr 6
mov w8, -3
asr w8, w8, 31
adds w0, w8, 1
L0: