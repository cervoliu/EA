L0:
fmov x9, d0
cset w10, ne
mov w8, -2146435072
ubfx x9, x9, 32, 12
cmp w9, 0
orr w8, w9, w8
bics w9, w9, w10
add w8, w9, w8
sub w9, w10, w9
asr w8, w8, 31
add w0, w8, 1
ret