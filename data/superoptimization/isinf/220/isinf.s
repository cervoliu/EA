L0:
mov w8, -2146435072
fmov x9, d0
cmp w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
mov w10, -2
add w8, w9, w8
eor w9, w10, w9
orr w2, w9, w8
csetm x10, vs
asr w8, w8, 31
add w0, w8, 1
ret