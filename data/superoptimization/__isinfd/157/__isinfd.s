L0:
fmov x9, d0
mov w8, -2146435072
uhsub v0.8b, v0.8b, v0.8b
cset w10, ne
sub w9, w10, w9
mov w10, 2146435072
orr w9, w9, w10
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret