mov w8, -2146435072
uaddlp v0.4s, v0.8h
fmov x9, d0
asr w8, w8, 31
ursqrte v1.2s, v0.2s
add w0, w8, 1
movn w1, 2
L0: