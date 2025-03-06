L0:
mov w8, -2146435072
fmov x9, d0
lsr w0, w8, 31
ret
ubfx x9, x9, 32, 31
frintz v0.4s, v0.4s