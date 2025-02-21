fmov x9, d0
mov w8, -2146435072
cmp w9, 0
cset w10, ne
lsrv w9, w10, w9
ubfx x9, x9, 32, 31
add w2, w9, w8
orr w9, w9, w10
mov w10, 2146435072
L0:
sqshrn2 v0.16b, v0.8h, asr 7
asr w8, w8, 31
add w0, w8, 1