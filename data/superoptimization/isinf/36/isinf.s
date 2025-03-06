L0:
mov w8, -2146435072
mov w10, 2146435072
fmov x9, d0
cmp w9, 0
csetm w10, ne
orr w9, w9, w10
add w8, w9, w8
sub w9, w10, w9
asr w8, w8, 31
orr w8, w9, w8
add w0, w8, 1