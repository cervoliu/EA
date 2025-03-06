L0:
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, 2146435072
cset w10, pl
cmp w9, w8
orr w9, w9, w10
cset w0, hi
ret