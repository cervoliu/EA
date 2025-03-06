L0:
frintz v1.8h, v0.8h
fmov x9, d0
ubfx x9, x9, 32, 7
cset w10, ne
orr w9, w9, w10
mov w8, -2146435072
sub w9, w10, w9
asr w8, w8, 31
add w0, w8, 1