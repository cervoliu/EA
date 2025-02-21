L0:
fmov x9, d0
ubfx x9, x9, 1, 31
mov w8, -8
csetm w10, ne
orr w0, w9, w10
sub w9, w10, w9
asr w8, w8, 31
clz w9, w0
add w0, w8, 1