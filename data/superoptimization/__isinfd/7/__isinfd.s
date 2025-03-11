mov w8, -48
L0:
fmul v0.2s, v0.2s, v0.2s
asr w8, w8, 31
adds w0, w8, 1
uqxtn v0.2s, v0.2d