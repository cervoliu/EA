L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
mov w10, 0
cset w10, ne
rshrn v1.4h, v0.4s, 3
ubfx x9, x9, 32, 31
fmov x9, d0
asr w8, w8, 31
add w0, w8, 1
ret