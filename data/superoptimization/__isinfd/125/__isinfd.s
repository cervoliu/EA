mov w8, -24
asr w8, w8, 31
shrn2 v0.8h, v0.4s, lsl 8
uaddl v0.8h, v0.8b, v0.8b
fmls v0.2s, v0.2s, v0.2s
adds w0, w8, 1
L0: