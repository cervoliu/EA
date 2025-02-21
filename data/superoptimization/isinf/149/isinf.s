L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 3
add w8, w9, w8
cset w9, ne
cmp w9, 0
orr w8, w9, w8
asr w8, w8, 31
mov w10, 2146435072
sub w9, w10, w9
add w0, w8, 1
ret