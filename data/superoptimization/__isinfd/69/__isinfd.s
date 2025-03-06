L0:
mov w8, -2146435072
fmov x9, d0
cset w10, ne
cmp w9, 0
asr w8, w8, 31
ror w9, w10, w9
ubfx x9, x9, 32, 31
add w8, w9, w8
orr w8, w9, w8
mov w0, 2146435072
add w0, w8, 1
ret