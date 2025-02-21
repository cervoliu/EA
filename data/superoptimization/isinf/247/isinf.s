L0:
fmov x9, d0
mov w8, -2146435072
asr w8, w8, 31
cmp w9, 0
ubfx x9, x9, 24, 31
csetm w10, ne
orr w9, w9, w10
mov w10, 2146435072
add w8, w9, w8
sub w9, w10, w9
orr w8, w9, w8
add w0, w8, 1