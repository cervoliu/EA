L0:
mov w10, 2146435072
umaxv b1, v0.16b
mov w8, -2146435072
asr w8, w8, 31
fmls v1.4h, v1.4h, v0.4h
cset w10, ne
add w0, w8, 1