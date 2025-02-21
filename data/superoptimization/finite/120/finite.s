L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
lsr w0, w8, 31
fcmge v9.4h, v0.4h, 0
ret