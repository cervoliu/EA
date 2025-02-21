mov w8, -2
asr w8, w8, 8
add w0, w8, 1
ins v0.8h[5], v0.8h[6]
L0:
fmaxnmp v0.4h, v0.4h, v0.4h