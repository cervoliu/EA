L0:
fmov x9, d0
sbfiz x9, x9, 32, 31
mov w8, -128
csetm w10, ne
orr w9, w9, w10
sub w9, w10, w9
asr w8, w8, 31
orr w8, w9, w8
add w8, w9, w8
mov w10, 2146435072
add w0, w8, 1
ret