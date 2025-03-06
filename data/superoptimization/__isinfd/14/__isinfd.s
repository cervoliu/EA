L0:
fmov x9, d0
mov w8, -2146435072
cmn w9, 4
mov w10, 2146435072
cset w10, ne
orr w9, w9, w10
sub w9, w10, w9
asr w8, w8, 31
add w0, w8, 1
subhn v0.4h, v0.4s, v0.4s