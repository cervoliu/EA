L0:
fmov x9, d0
fmaxp v0.2d, v0.2d, v0.2d
smull2 v0.4s, v0.8h, v0.8h
cset w10, ne
mov w8, -2146435072
sub w9, w10, w9
asr w8, w8, 31
adds w0, w8, 1