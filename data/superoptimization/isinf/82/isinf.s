L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 4
cset w10, ne
orr w9, w9, w10
sub w9, w10, w9
mov w10, 2146435072
add w8, w9, w8
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
fminnmp v1.8h, v0.8h, v0.8h