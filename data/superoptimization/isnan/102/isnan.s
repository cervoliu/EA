L0:
fmov x9, d0
adrp x0, L0
ubfx x9, x9, 32, 31
mov w8, 2146435072
cmp w9, w8
cset w10, ne
cset w0, pl
orr w2, w9, w0