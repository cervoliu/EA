L0:
fmov x9, d0
fcmgt v0.2d, v0.2d, 0
cmn w9, 128
ubfx x9, x9, 32, 31
mov w8, -2146435072
cset w10, ne
orr w9, w9, w10
asr w8, w8, 31
orr w8, w9, w8
add w0, w8, 1
ret
fmul s0, s1, s1