mov w8, -8
L0:
asr w8, w8, 31
fminv h0, v0.8h
adds w0, w8, 1
smull2 v0.2d, v0.4s, v0.4s