L0:
fmov x9, d0
cset w10, ne
mov w8, -2146435072
bic w9, w9, w10
mov w10, -48
asr w8, w8, 31
ubfx x9, x9, 32, 31
fcmle v0.8h, v0.8h, 0
cmp w9, 0
add w0, w8, 1
ret
sbfx x9, x9, 48, 16