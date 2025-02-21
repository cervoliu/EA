L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 2
ubfx x9, x9, 32, 31
cset w10, hs
frintn v0.4h, v0.4h
sub w9, w10, w9
orr w9, w9, w10
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret