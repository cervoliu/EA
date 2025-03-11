mov w8, 2146435072
fmov x9, d0
cmp w9, 0
L0:
ubfx x9, x9, 32, 2
cmp w9, w8
cset w0, hi