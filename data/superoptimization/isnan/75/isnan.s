L0:
fmov x9, d0
cmn w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
orr w9, w9, w10
mov w8, 2146435072
clz w9, w8
cset w0, hi
ret