L0:
cset w10, ne
fmov x9, d0
ubfx x9, x9, 6, 31
mov w8, 2146435072
orr w9, w9, w10
cmp w9, w8
csetm w0, hi
ret