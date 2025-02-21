L0:
mov w8, 2146435072
cset w10, ne
fmov x9, d0
cmp w9, w8
orr w9, w9, w9
sbfx x9, x9, 32, 31
cmp w9, 4
csetm w0, hi