L0:
fmov x9, d0
mov w8, -2146435072
lsr w0, w8, 31
ubfx x9, x9, 32, 31
ret
add w8, w9, w8
fmov v8.2d[1], x9