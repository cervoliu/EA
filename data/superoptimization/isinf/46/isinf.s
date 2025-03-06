L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 6, 31
cset w10, ne
sub w9, w10, w9
mov w10, 2146435072
add w8, w9, w8
orr w8, w9, w8
asr w8, w8, 31
cmp w9, 0
add w0, w8, 1
ret
fminnmv s0, v1.4s