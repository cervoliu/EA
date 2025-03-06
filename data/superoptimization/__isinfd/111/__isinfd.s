fmaxp v0.8h, v0.8h, v0.8h
mov w8, -2146435072
L0:
fmov x9, d0
asr w8, w8, 31
add w0, w8, 1
ubfiz w8, w9, 16, 1
frintm v0.2d, v0.2d
ubfx x9, x9, 32, 31