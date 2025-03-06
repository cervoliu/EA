L0:
fmov x9, d0
mov w8, 2146435072
cmp w9, 0
ubfx x9, x9, 32, 6
cset w10, ne
cmp w9, w8
cset w0, hi
ret
fcmgt v0.4h, v0.4h, 0