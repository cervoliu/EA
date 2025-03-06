L0:
mov w8, 2146435072
fmov x9, d0
cmn w9, 0
ubfx x9, x9, 32, 31
cset w10, ls
orr w9, w9, w10
cset w0, hi