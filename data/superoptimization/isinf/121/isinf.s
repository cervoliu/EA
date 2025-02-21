fmaxnmv h1, v0.4h
mov w8, 12
srshr v0.8h, v0.8h, asr 6
asr w8, w8, 31
smov w0, v1.8h[5]
fcmle v0.8h, v0.8h, 0
shrn v1.2s, v1.2d, 32
cmtst v1.2d, v0.2d, v0.2d
L0: