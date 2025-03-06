fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
cset w10, ne
orr w9, w9, w10
add w8, w9, w8
sub w9, w10, w9
L0:
asr w8, w8, 31
sshl v0.2s, v0.2s, v0.2s
add w0, w8, 1