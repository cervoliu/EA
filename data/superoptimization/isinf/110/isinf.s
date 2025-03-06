L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
orr w9, w8, w10
fcmlt v0.4h, v0.4h, 0
bics w9, w10, w9
ubfx x9, x9, 32, 31
eor w8, w9, w8
asr w8, w8, 31
add w0, w8, 1
ret