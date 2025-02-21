L0:
fmov x9, d0
mov w8, 2146435072
cmp w9, 1
ubfx x9, x9, 32, 31
cset w10, ne
cinc x8, x9, hi
cmp w9, w8
cset w0, hi
ret