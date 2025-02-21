fcmge v0.4h, v0.4h, 0
mov w8, -24
sqdmull2 v0.2d, v0.4s, v0.4s[3]
L0:
asr w8, w8, 31
adds w0, w8, 1