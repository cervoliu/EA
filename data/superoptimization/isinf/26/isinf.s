L0:
fmov x9, d0
cset w10, ne
mov w8, -2146435072
umulh x9, x10, x9
ubfx x9, x9, 32, 32
orr w9, w9, w10
mov w1, 2146435072
add w8, w9, w8
orr w8, w9, w8
asr w9, w10, w9
asr w8, w8, 31
add w0, w8, 1
ret