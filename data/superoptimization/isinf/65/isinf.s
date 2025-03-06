L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
add w8, w9, w8
mov w10, 2146435072
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
adds w0, w8, 1
ret
frinti v1.2d, v0.2d