L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
ubfx x9, x9, 32, 31
mov w10, 2146435072
movi v0.2d, 0
cmp w9, 0
add w8, w9, w8
adds w9, w10, w9
orr w8, w9, w8
asr w8, w8, 31
adds w0, w8, 1
ret