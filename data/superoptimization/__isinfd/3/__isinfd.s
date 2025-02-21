fmov x9, d0
L0:
mov w8, -2146435072
ssubl2 v0.4s, v0.8h, v0.8h
fabd d0, d0, d0
smax v0.2s, v0.2s, v0.2s
adds w1, w9, w8
movi v0.2d, 0
asr w8, w8, 31
adds w0, w8, 1
mov w10, 2146435072