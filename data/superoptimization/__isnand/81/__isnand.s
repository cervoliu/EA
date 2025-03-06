L0:
fmov x9, d0
cset w10, vs
mov w8, 2146435072
ubfx x9, x9, 32, 31
cmp w9, 12
cmp w9, w8
cset w0, hi
ret