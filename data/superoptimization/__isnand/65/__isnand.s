fmin d0, d0, d0
cset w10, ne
mov w8, 2146435072
ubfx x9, x8, 32, 31
L0:
cmp w9, w8
fmov x9, d0
orr w1, w9, w10
cset w0, hi