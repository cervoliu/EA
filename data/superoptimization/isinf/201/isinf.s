L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
mov w1, 31
add w8, w9, w8
asr w8, w8, 31
orr w9, w9, w10
orr w8, w9, w8
sub w9, w10, w9
add w0, w8, 1
ret