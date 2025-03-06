fmov x9, d0
mov w8, -2146435072
mov w10, 2146435072
cmp w9, 0
sub w9, w10, w9
cset w10, hi
ubfx x9, x9, 32, 31
orr w9, w9, w10
L0:
asr w8, w8, 31
add w0, w8, 1
orr w8, w9, w8