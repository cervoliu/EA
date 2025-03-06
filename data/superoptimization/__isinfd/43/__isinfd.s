mov w8, -2146435072
smax v0.2s, v0.2s, v0.2s
L0:
facge h0, h0, h0
asr w8, w8, 31
add w0, w8, 1
frintx v0.2s, v0.2s
facge d0, d0, d0