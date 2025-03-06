L0:
fmov x9, d0
cmn w9, 3
mov w8, 2146435072
orr w8, w9, w8
cset w0, hi
ubfx x9, x9, 32, 31