L0:
mov w8, -2146435072
fmov x9, d0
frintn v1.2d, v0.2d
cset w10, ne
orr w9, w8, w10
mov w0, 2146435072
add w8, w9, w8
sub w8, w10, w9
orr w8, w9, w8
asr w8, w8, 31
bfxil x9, x9, 32, 31
add w0, w8, 1
mvn x8, x10