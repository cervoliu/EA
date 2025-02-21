L0:
fmov x9, d0
cset w10, ne
ubfx x9, x9, 32, 31
lsrv w2, w9, w10
mov w10, 2146435072
mov w8, -2146435072
eor w8, w9, w8
sub w9, w10, w9
asr w8, w8, 31
orr w8, w9, w8
add w0, w8, 1
ret