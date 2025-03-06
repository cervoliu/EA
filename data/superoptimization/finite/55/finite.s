L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
lsr w0, w8, 31
ret
fcmgt v0.4h, v8.4h, 0
sqxtun2 v8.8h, v9.4s