fmov x9, d0
cset w10, ne
ubfx x9, x9, 32, 2
mov w8, 2146435072
L0:
orr w9, w9, w10
cmp w9, w8
cset w0, hs
ret