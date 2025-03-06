shl v0.2s, v0.2s, asr 6
uxtl v0.4s, v0.4h
mov w8, -2146435072
asr w8, w8, 31
fmaxp v0.4h, v0.4h, v0.4h
sri v0.16b, v0.16b, asr 2
adds w0, w8, 1
L0: