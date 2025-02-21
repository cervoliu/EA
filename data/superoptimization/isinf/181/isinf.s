L0:
fmov x9, d0
mov w8, -2146435072
frintm v0.8h, v0.8h
ubfx x9, x9, 32, 31
cset w10, ne
subs w9, w9, w10
mov w10, 2146435072
add w8, w9, w8
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret