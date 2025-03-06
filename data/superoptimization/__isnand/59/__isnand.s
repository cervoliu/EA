L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 31
cmp w9, w8
cset w0, hi
rsubhn2 v0.16b, v0.8h, v0.8h