L0:
mov w8, -2146435072
fmov x9, d0
cmp w9, 0
fcmgt v0.2d, v0.2d, 0
add w8, w9, w8
orr w8, w9, w8
mov w10, 2146435072
ubfx x9, x9, 32, 31
asr w8, w8, 31
add w0, w8, 1
ret