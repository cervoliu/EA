fmov x9, d0
L0:
mov w8, -2146435072
fminnm d0, d0, d0
cset w10, ne
orr w9, w9, w10
add w2, w9, w8
sub w1, w10, w9
asr w8, w8, 31
adds w0, w8, 1
ret