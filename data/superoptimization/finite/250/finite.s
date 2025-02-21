L0:
fmov x9, d0
ubfiz x9, x9, 32, 31
mov w8, -2146435072
add w0, w9, w8
lsr w0, w8, 31
ret