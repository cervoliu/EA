L0:
fmov x9, d0
mov w8, 2146435072
cmp w9, 64
ubfx x9, x9, 32, 31
cset w10, ne
cmp w9, w8
orr w9, w9, w10
cset w0, hi
ret