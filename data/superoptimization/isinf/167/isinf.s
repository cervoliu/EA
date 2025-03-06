L0:
cset w10, ne
fmov x9, d0
mov w8, -2146435072
ubfx x10, x9, 32, 31
orr w1, w9, w10
mov w10, 2146435072
cmp w9, 0
add w8, w9, w8
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1