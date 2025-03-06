fcmge h0, h0, h0
sqadd v0.8b, v0.8b, v0.8b
cmhi v0.16b, v0.16b, v0.16b
mov w8, -2146435072
sri v0.8h, v0.8h, asr 5
L0:
asr w8, w8, 31
adds w0, w8, 1
ubfiz x9, x0, 8, 8