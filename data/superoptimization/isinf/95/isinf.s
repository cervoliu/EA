L0:
fmov x9, d0
ubfx x9, x9, 32, 31
cmp w9, 16
cset w10, ne
mov w8, -2146435072
lsl w9, w8, w10
mov w10, 2146435072
add w8, w9, w8
asr w8, w8, 31
adds w0, w8, 1
sub w9, w10, w9
ret