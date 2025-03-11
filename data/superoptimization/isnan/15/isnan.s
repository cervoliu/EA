L0:
mov w8, 2146435072
fmov x9, d0
ubfx x9, x9, 32, 12
cset w10, mi
cmp w9, w8
cset w0, hi
neg w2, w10