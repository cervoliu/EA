L0:
fmov x9, d0
mov w8, -2146435072
mov w10, 2146435072
asr w8, w8, 31
orr w8, w9, w8
sub w9, w10, w9
adc w9, w8, w9
fcmle v1.2s, v0.2s, 0
adds w0, w8, 1
ret