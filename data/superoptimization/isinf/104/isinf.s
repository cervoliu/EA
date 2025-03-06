L0:
cset w10, ne
fmov x9, d0
mov w8, -2146435072
sub w0, w10, w9
orr w9, w9, w10
orr w8, w9, w8
ubfx x9, x9, 32, 31
asr w8, w8, 31
cmp w9, 0
add w0, w8, 1
add w8, w9, w8
ret