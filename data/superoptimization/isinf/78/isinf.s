L0:
fmov x9, d0
mov w8, -2146435072
cset w10, hs
ubfx x9, x9, 32, 31
sub w9, w10, w9
fmin d0, d0, d0
asr w8, w8, 31
add w0, w8, 1
add w8, w9, w8
ret