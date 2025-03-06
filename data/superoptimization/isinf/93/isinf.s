mov w8, -2146435072
fmov x9, d0
L0:
cset w10, ne
sub w10, w10, w9
bfxil x9, x9, 32, 31
fmaxnmp v1.2d, v0.2d, v0.2d
asr w8, w8, 31
adds w0, w8, 1
facgt s0, s0, s0