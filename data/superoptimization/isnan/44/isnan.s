L0:
fmov x9, d0
addp v0.4s, v0.4s, v0.4s
mov w8, 2146435072
ubfx x9, x9, 32, 31
cset w10, ne
cmp w9, w8
cset w0, hi