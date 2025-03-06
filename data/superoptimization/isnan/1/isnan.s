L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 3
cset w10, ne
orr w9, w9, w10
cmp w9, w8
cset w0, hi
ret
mneg w2, w10, w1