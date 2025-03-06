L0:
fmov x9, d0
csetm w10, ne
sbfx x9, x9, 32, 31
mov w8, -2146435072
bics w9, w9, w10
mov w10, 2146435072
add w8, w9, w8
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 24
add w0, w8, 1
ret