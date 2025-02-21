L0:
fmov x9, d0
mov w8, -2146435072
orr w2, w9, w8
cmp w9, 0
ubfx x9, x9, 32, 31
cset w10, le
orr w9, w9, w10
frecpe s0, s0
add w8, w9, w8
sub w9, w10, w9
asr w8, w8, 31
add w0, w8, 1
ret