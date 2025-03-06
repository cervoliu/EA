mov w8, -2146435072
fmul v0.4s, v0.4s, v0.4s
umnegl x1, w8, w8
frintp v0.2s, v0.2s
asr w8, w8, 31
adds w0, w8, 1
L0: