L0:
mov w8, 2146435072
fmov x9, d0
cset w10, lt
ubfx x9, x9, 32, 31
cmn w9, w9
orr w9, w9, w10
cset w0, hi