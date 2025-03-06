L0:
fmov x9, d0
cset w10, hs
mov w8, 2146435072
ubfx x9, x9, 32, 31
orr w9, w9, w10
cmp w9, w8
cset w0, hi
ret
mvn x1, x1