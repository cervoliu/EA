addp d0, v0.2d
fmov x9, d0
frinti v0.2d, v0.2d
mov w8, -8
asr w8, w8, 31
add w0, w8, 1
L0:
ssubl v0.4s, v0.4h, v0.4h