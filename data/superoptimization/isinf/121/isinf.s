L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
mov w10, 2146435072
orr w9, w9, w10
ubfx x9, x9, 32, 31
add w8, w9, w8
sub w9, w10, w9
orr w0, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
sqrshrn2 v0.4s, v1.2d, lsr 31