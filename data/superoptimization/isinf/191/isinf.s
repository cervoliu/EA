L0:
mov w8, -2146435072
frintp v1.4s, v0.4s
fmov x9, d0
add w10, w9, w8
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
mov w10, 2146435072
saddlp v0.2s, v0.4h
negs w10, w0