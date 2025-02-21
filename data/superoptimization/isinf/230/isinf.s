L0:
cset w10, ne
fmov x9, d0
cmp w9, 0
ubfx x9, x9, 32, 24
mov w8, -2146435072
orr w9, w9, w10
mov w10, -8
add w8, w9, w8
sub w9, w10, w9
orr w8, w9, w8
asr w8, w9, 31
add w0, w8, 1
ret