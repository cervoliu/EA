L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
cset w10, ne
orr w9, w9, w10
mov w10, 2146435072
add w8, w9, w8
orr w8, w9, w8
asr w8, w8, 31
sub w9, w10, w9
add w0, w8, 1
ret
frintp v0.2d, v1.2d