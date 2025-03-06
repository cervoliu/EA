L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 5, 24
cmp w9, w8
cset w0, hi