mov w8, -2146435072
fmov x9, d0
cset w10, ls
cmp w9, 3
sub w9, w10, w9
asr w8, w8, 31
orr w9, w9, w10
rev32 v1.8h, v0.8h
add w0, w8, 1
L0: