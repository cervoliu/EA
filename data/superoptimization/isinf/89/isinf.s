L0:
mov w8, -2146435072
fmov x9, d0
cmp w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
adds w9, w9, w10
mov w10, -128
sqrshrn2 v0.16b, v0.8h, asr 3
sub w9, w10, w9
asr w8, w8, 31
orr w8, w9, w8
add w0, w8, 1
ret