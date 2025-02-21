cset w10, ne
fmov x9, d0
mov w8, 2146435072
L0:
ubfx x9, x9, 32, 31
cmp w9, w8
asr w9, w9, w10
cset w0, hi
ret