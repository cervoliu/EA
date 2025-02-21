L0:
fmov x9, d0
mov w8, 2146435072
cset w10, ne
ubfx x9, x9, 12, 31
orr w1, w9, w10
cmp w9, w8
cset w0, hi
cmn w9, 1
ret