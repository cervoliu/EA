L0:
mov w8, -2146435072
fmov x9, d0
cset w10, ne
sub w9, w10, w9
add w8, w9, w8
fabs s1, s0
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
cmp w9, 0
ret
saddw v0.8h, v0.8h, v1.8b