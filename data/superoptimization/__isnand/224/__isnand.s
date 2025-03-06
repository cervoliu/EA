L0:
fmov x9, d0
mov w8, 2146435072
cmn w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
orr w9, w9, w10
csetm w0, hi
ret