L0:
fmov x9, d0
cmp w9, 0
mov w8, -2146435072
ubfx x9, x9, 32, 31
cset w10, ne
orr w9, w9, w10
mov w10, 2146435072
add w8, w9, w8
ssubw2 v0.4s, v0.4s, v0.8h
asr w8, w8, 31
orr w8, w9, w8
add w0, w8, 1
ret