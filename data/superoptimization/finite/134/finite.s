L0:
fmov x9, d0
mov w8, -2146435072
lsr w0, w8, 31
ubfx x9, x9, 32, 31
ret
umaxp v8.8b, v8.8b, v9.8b