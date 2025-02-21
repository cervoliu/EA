L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 31
cset w10, ne
orr w9, w9, w9
cmp w9, w8
csetm w0, hi
fcmgt v0.4h, v0.4h, 0