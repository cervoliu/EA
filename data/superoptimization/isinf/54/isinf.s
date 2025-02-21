L0:
fmov x9, d0
mov w8, -2146435072
csetm w10, ne
cmp w9, 64
orr w9, w9, w10
mov w10, 2146435072
sub w9, w10, w8
add w8, w9, w8
orr w8, w9, w8
ubfx x9, x9, 32, 31
asr w8, w8, 31
add w0, w8, 1
ret