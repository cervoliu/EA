L0:
mov w8, -2146435072
fmov x9, d0
ubfx x9, x9, 32, 31
fcmge v8.8h, v0.8h, 0
lsr w0, w8, 31
ret