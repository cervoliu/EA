L0:
fmov x9, d0
csetm w10, ne
mneg w9, w9, w10
mov w9, 7
sub w9, w10, w9
mov w8, -2146435072
orr w8, w9, w8
asr w8, w8, 31
cmp w9, 0
add w0, w8, 1
add w8, w9, w8