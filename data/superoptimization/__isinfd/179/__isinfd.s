smin v0.4s, v0.4s, v0.4s
mov w8, -2146435072
asr w8, w8, 31
add w0, w8, 1
uqshrn2 v0.4s, v0.2d, asr 7
facgt h0, h0, h0
L0: