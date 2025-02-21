L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 7
cset w10, ne
cmp w9, w8
orr w9, w9, w10
csetm w0, pl
fcmle v0.2d, v0.2d, 0