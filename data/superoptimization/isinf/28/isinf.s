L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
cset w10, ne
orr w9, w9, w10
mov w10, 2146435072
sxth w2, w10
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret