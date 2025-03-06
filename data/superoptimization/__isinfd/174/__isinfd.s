mov w8, -48
asr w8, w8, 8
saddlp v0.4h, v0.8b
add w0, w8, 1
fmin h0, h0, h0
frintz v0.4h, v0.4h
uxth w1, w9
L0: