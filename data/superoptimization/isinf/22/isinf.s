L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
cset w10, ne
asr w8, w8, 31
movn w1, 2, 0
mov w10, 2146435072
fnmul s0, s0, s0
sub w9, w10, w9
orr w8, w9, w8
ubfx x9, x9, 32, 8
add w0, w8, 1
ret
fmaxnmp v0.2d, v1.2d, v1.2d