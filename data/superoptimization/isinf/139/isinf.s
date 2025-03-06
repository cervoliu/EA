mov w10, 2146435072
fcmle v1.4h, v0.4h, 0
fminnmp v0.4h, v0.4h, v1.4h
fabd h0, h0, h1
mov w8, -2146435072
adds w9, w10, w8
L0:
asr w8, w8, 31
add w2, w9, w8
add w0, w8, 1