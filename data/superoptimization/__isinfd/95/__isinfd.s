mov w8, -2146435072
sshl v0.8b, v0.8b, v0.8b
L0:
fsub h0, h0, h0
asr w8, w8, 31
fminnm s0, s0, s0
raddhn2 v0.16b, v0.8h, v0.8h
add w0, w8, 1