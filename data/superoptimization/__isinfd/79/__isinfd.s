L0:
fmov x9, d0
mov w8, -2146435072
asr w8, w8, 31
adds w0, w8, 1
rorv w10, w8, w9
fcmlt v0.4h, v0.4h, 0
cmlt v0.2s, v0.2s, 0