mov w8, -2146435072
fsub s0, s0, s0
uminv b0, v0.16b
fabs s0, s0
asr w8, w8, 31
bic v0.8b, v0.8b, v0.8b
add w0, w8, 1
L0: