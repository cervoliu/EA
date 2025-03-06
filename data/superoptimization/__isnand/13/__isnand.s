cset w10, ne
fmov x9, d0
mov w8, 2146435072
L0:
orr w9, w9, w10
ubfx x9, x9, 3, 31
cmp w9, w8
cset w0, hi
ret