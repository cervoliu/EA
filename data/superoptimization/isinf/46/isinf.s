L0:
fmov x9, d0
cset w10, ne
mov w8, -2146435072
ubfx x9, x9, 32, 31
orr w9, w9, w10
add w8, w9, w8
sub w9, w10, w9
asr w8, w8, 31
add w0, w8, 1
ret
extr x1, x2, x0, 1