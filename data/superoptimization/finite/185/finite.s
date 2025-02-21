L0:
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, -2146435072
fcmle v8.2d, v0.2d, 0
lsr w0, w8, 31