L0:
fmov x9, d0
cmp w9, 0
mov w8, -2146435072
csetm w10, ne
sqsub v0.16b, v0.16b, v0.16b
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
orr w9, w9, w10
add w0, w8, 1
ret