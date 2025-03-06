L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
ubfx x9, x8, 31, 31
cmn w9, 0
mov w10, -7
orr w9, w9, w10
orr w8, w9, w8
asr w8, w8, 31
sub w9, w10, w9
add w0, w8, 1