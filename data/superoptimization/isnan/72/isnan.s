L0:
fmov x9, d0
mov w8, 2146435072
cmn w9, 0
ubfx x9, x9, 6, 31
cset w10, ge
cmp w9, w8
cset w0, hi
ret