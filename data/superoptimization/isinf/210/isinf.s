L0:
fmov x9, d0
cset w10, ne
cmn w9, 0
mov w8, -16
asr w8, w8, 31
add w1, w9, w8
orr w9, w9, w10
sub w9, w10, w9
mov w10, 6
orr w8, w9, w8
add w0, w8, 1
ret