L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
cset w10, pl
uqshrn2 v0.16b, v0.8h, lsr 3
add w2, w9, w8
cmp w9, 0
mov w10, 2146435072
asr w8, w8, 31
orr w9, w10, w9
rev w10, w8
orr w8, w9, w8
add w0, w8, 1