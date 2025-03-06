L0:
fmov x9, d0
mov w8, -2146435072
ubfx x9, x9, 32, 31
lsr w0, w8, 31
ret
rbit v8.8b, v0.8b