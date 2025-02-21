fmov x9, d0
L0:
mov w8, -2146435072
lsr w0, w8, 31
ubfiz x9, x9, 0, 31
frintz v8.4s, v0.4s