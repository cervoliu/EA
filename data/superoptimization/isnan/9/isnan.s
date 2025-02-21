L0:
mov w8, 2146435072
fmov x9, d0
cset w10, ne
ubfx x9, x9, 32, 2
cmp w9, w8
orr w9, w9, w10
cset w0, hi