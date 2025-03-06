L0:
fmov x9, d0
mov w8, -2146435072
ubfiz x9, x9, 32, 24
mov w10, 2146435072
add w8, w9, w8
orr w9, w9, w10
sub w9, w10, w9
orr w8, w9, w8
cmp w9, 0
asr w8, w8, 31
add w0, w8, 1
ret