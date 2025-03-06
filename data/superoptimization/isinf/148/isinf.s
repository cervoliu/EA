L0:
fmov x9, d0
cmn w9, 8
shll v1.8h, v0.8b, lsl 8
csetm w10, ne
mov w8, -2146435072
orr w9, w10, w10
sub w9, w10, w9
asr w8, w8, 31
eor w8, w9, w8
add w0, w8, 1
ret