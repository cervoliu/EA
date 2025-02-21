L0:
fmov x9, d0
umax v0.8b, v0.8b, v0.8b
ubfx x9, x9, 32, 3
cset w10, ne
mov w8, 2146435072
cmp w9, w8
cset w0, hi
ret