L0:
fmov x9, d0
mov w10, 2146435072
smaxv h0, v0.4h
mov w8, -2146435072
cset w10, ne
asr w8, w8, 31
fmov x10, d0
sub w9, w10, w9
add w0, w8, 1
ret