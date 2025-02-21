L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 2
asr w8, w8, 31
cset w10, ne
orr w9, w8, w10
mov w10, 2146435072
add w8, w9, w8
orr w8, w9, w8
ubfx x9, x8, 32, 31
adds w0, w8, 1
ret