L0:
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, -2146435072
cset w10, ne
orr w9, w9, w10
mov w9, 2146435072
add w8, w9, w8
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
fminnmp v0.2d, v0.2d, v0.2d