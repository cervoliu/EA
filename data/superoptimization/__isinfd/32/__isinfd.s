L0:
fmov x9, d0
cset w10, ne
cmp w9, 0
mov w8, -2146435072
orr w9, w9, w10
mov w10, 2146435072
add w8, w9, w8
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret
cmgt v0.16b, v0.16b, v0.16b