L0:
mov w8, 2146435072
fmov x9, d0
cmp w9, 0
cset w10, ne
ubfx x9, x9, 32, 31
cmp w9, w8
cset w0, hi
ret