L0:
mov w9, 5
csetm w10, ne
fabs d0, d0
sub w9, w10, w9
orr w8, w9, w9
fminnmp v0.2d, v0.2d, v0.2d
asr w8, w8, 31
add w0, w8, 1
ret