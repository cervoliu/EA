L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
cmp w9, 0
asr w8, w8, 31
smaxv h0, v0.8h
sbc x1, x10, x9
sub w9, w10, w9
orr w8, w9, w8
add w0, w8, 1