L0:
fmov x9, d0
mov w8, -2146435072
lsr w0, w8, 31
ubfx x9, x9, 32, 31
ret
bit v8.16b, v9.16b, v0.16b