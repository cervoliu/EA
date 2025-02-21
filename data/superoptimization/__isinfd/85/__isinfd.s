sabal v0.8h, v0.8b, v0.8b
fmaxp v0.2d, v0.2d, v0.2d
mov w8, -5
L0:
fmaxnmv h0, v0.8h
fmov w0, s0
asr w8, w8, 24
add w0, w8, 1
movi v0.2d, 0
frinti v0.4h, v0.4h