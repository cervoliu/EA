L0:
fmov x9, d0
mov w8, -2146435072
add w0, w9, w8
lsr w0, w8, 31
ret
sqdmlal2 v9.2d, v8.4s, v9.4s