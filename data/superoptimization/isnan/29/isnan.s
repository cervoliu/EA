L0:
fmov x9, d0
ubfx x9, x9, 32, 31
cset w10, ne
cmp w9, w9
orr w9, w9, w10
mov w8, 2146435072
csetm w0, hi