sminv h0, v0.4h
fmul v0.2d, v0.2d, v0.2d
mov v0.8b, v0.8b
mov w8, -2146435072
asr w8, w8, 31
fcmge s0, s0, s0
L0:
adds w0, w8, 1