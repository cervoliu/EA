L0:
fmov x9, d0
mov w10, 2146435072
mov w8, -2146435072
asr w8, w8, 31
sub w9, w10, w9
cmp w9, 7
adds w0, w8, 1
sxtl2 v1.2d, v0.4s
add w8, w9, w8
ret