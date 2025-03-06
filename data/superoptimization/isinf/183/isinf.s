cset w10, ne
fmov x9, d0
ubfx x9, x9, 32, 24
sbcs w9, w9, w10
L0:
mov w8, -2146435072
add w8, w9, w8
mov w10, 2146435072
asr w8, w8, 31
sub w9, w10, w10
adds w0, w8, 1
add w8, w9, w8