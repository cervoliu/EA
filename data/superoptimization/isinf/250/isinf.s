L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
umov x0, v0.2d[1]
mov w10, 2146435072
add w8, w9, w8
sub w9, w10, w9
sxtb w1, w9
asr w8, w8, 31
orr w9, w9, w10
add w0, w8, 1
ret