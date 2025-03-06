L0:
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, -2146435072
lsr w0, w8, 31
ret
fminnmp v0.4h, v8.4h, v9.4h