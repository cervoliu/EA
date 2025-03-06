L0:
fmov x9, d0
cset w10, ne
cmp w9, 0
ubfx x9, x9, 24, 4
mov w8, 2146435072
cmp w9, w9
cset w0, hi
ret