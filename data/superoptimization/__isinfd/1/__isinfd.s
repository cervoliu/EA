mov w8, -2146435072
sabal2 v0.2d, v0.4s, v0.4s
usubw2 v0.4s, v0.4s, v0.8h
mov w8, -8
bic v0.16b, v0.16b, v0.16b
asr w8, w8, 31
add w0, w8, 1
L0: