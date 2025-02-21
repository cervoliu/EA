csetm w10, ne
L0:
fmov x9, d0
mov w8, 2146435072
orr w9, w9, w10
ubfx x9, x8, 32, 31
cmp w9, w8
cset w0, hi