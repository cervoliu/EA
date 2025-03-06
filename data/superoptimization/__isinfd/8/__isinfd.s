L0:
cset w10, ne
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 24, 31
fcmlt v0.2d, v0.2d, 0
adcs w9, w9, w8
fcmlt v0.8h, v0.8h, 0
asr w8, w8, 31
add w0, w8, 1