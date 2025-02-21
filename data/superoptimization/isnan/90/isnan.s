L0:
fmov x9, d0
ubfx x9, x9, 32, 31
cset w10, ne
mov w8, 2146435072
fmaxnmp v0.4s, v0.4s, v0.4s
cmp w10, w8
cset w0, hi
ret