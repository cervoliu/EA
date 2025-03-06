L0:
fmov x9, d0
mov w8, -2146435072
cmp w9, 0
cset w10, ne
ubfx x9, x9, 32, 31
orr w9, w9, w10
fcmlt v0.4s, v0.4s, 0
mov w10, 2146435072
asr w8, w8, 31
add w0, w8, 1
ret