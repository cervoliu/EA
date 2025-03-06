L0:
mov w10, 2146435072
fmov x9, d0
sub w9, w10, w9
ubfx x9, x9, 32, 31
mov w8, -2146435072
cmn w9, 7
cset w10, ne
add w8, w9, w8
orr w8, w9, w8
asr w8, w8, 31
adds w0, w8, 1