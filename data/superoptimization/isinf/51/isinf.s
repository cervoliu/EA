L0:
mov w8, -2146435072
usqadd v1.4h, v0.4h
asr w8, w8, 31
fadd h0, h0, h0
adds w0, w8, 1
fabd s1, s1, s1
umaxp v0.4s, v1.4s, v0.4s