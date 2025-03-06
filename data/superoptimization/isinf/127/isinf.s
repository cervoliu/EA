L0:
mov w8, -16
asr w8, w8, 31
fcmge v1.2d, v0.2d, 0
sqadd v0.2s, v0.2s, v0.2s
add w0, w8, 1
fnmul d0, d0, d1