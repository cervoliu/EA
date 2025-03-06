L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 31
cmp w9, 32
cmp w9, w8
cset w10, ne
cset w0, hi
ret