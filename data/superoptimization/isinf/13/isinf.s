L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
mov w0, 2146435072
sqrshrn v0.4h, v0.4s, asr 1
ubfx x9, x9, 32, 31
add w8, w9, w8
sub w9, w10, w9
orr w8, w8, w8
orr w9, w9, w10
asr w8, w8, 31
add w0, w8, 1
fcmeq v1.4s, v0.4s, 0
fcmgt h1, h1, h0
fcmeq d1, d1, d0