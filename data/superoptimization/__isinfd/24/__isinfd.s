cset w10, ne
frintx v0.2d, v0.2d
fmov x9, d0
mov w8, -2146435072
L0:
asr w8, w8, 31
sub w9, w10, w9
ubfx x9, x9, 32, 31
cmp w9, 0
add w0, w8, 1