L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
ubfx x9, x9, 32, 31
cmhs v0.16b, v0.16b, v0.16b
mov w10, 2146435072
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
fmaxp v0.4h, v0.4h, v0.4h
sabal2 v0.2d, v0.4s, v0.4s