L0:
fmov x9, d0
mov w8, -2146435072
mov w10, 2146435072
ubfx x9, x9, 7, 31
cset w10, eq
orr w9, w9, w10
add w8, w9, w8
sub w9, w10, w9
add w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
fminnm s0, s1, s0