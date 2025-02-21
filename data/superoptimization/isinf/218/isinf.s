mov w8, -4
L0:
fmov x9, d0
cmp w9, 0
fmax h0, h0, h0
cset w10, ne
orr w9, w9, w10
add w8, w9, w8
sub w9, w10, w9
mov w10, 2146435072
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret