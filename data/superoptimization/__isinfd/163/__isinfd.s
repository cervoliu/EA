mov w8, -32
asr w8, w8, 31
fmaxp v0.2s, v0.2s, v0.2s
L0:
facgt s0, s0, s0
adds w0, w8, 1
fminp v0.2s, v0.2s, v0.2s