L0:
fmov x9, d0
mov w8, 2146435072
cmn w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
cset w0, hi
cmp w9, w8
orr w9, w9, w10
ret