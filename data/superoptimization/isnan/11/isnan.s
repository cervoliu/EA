L0:
fmov x9, d0
mov w8, 2146435072
cset w10, ne
ubfx x9, x9, 24, 31
cmn w9, 0
cmp w9, w8
cset w0, hi