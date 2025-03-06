L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
cset w10, pl
add w8, w9, w8
fminnm d1, d0, d0
orr w9, w9, w10
sub w0, w10, w9
asr w8, w8, 31
add w0, w8, 1
ret