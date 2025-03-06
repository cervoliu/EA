mov w8, -2146435072
fmov x9, d0
L0:
asr w8, w8, 31
add w0, w8, 1
fmaxp v0.2d, v0.2d, v0.2d
orr w1, w9, w8
facgt d0, d0, d0
ccmp w1, 16, 2, le