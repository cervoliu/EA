uaddl v0.4s, v0.4h, v0.4h
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
ubfx x9, x9, 32, 31
L0:
mov w10, 2146435072
cset w2, pl
orr w9, w9, w10
cset w10, ne
asr w8, w8, 31
add w0, w8, 1
sshr v1.8h, v0.8h, lsr 6