L0:
mov w8, 2146435072
csetm w10, ne
fmov x9, d0
cmp w9, 0
ubfx x9, x9, 24, 31
cmp w9, w8
cset w0, hi
ret