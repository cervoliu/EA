mov w8, -2146435072
asr w8, w8, 31
add w0, w8, 1
sxtb w10, w0
fminnmv h0, v0.4h
rev64 v0.2s, v0.2s
L0:
fminnm d0, d0, d0