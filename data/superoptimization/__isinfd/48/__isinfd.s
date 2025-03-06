L0:
fmov x9, d0
mov w8, -2146435072
shll2 v0.2d, v0.4s, lsl 32
orr w8, w9, w8
fmov h0, w9
fmin h0, h0, h0
asr w8, w8, 31
add w0, w8, 1
ret