cset w10, ne
cmp w10, 48
mov w8, 2146435072
fmov x9, d0
ubfx x9, x9, 32, 31
L0:
negs w9, w8
cset w0, hi