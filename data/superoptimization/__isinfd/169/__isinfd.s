fmaxv h0, v0.4h
fmov x9, d0
mov w8, -2146435072
L0:
orr w8, w9, w8
fabd s0, s0, s0
asr w8, w8, 31
add w0, w8, 1