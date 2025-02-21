L0:
mov w8, -2146435072
fmov x9, d0
ubfx x9, x9, 32, 31
cinc w2, w8, hs
lsr w0, w8, 31
ret