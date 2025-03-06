L0:
fmov x9, d0
ubfx x9, x9, 32, 8
cset w10, le
mov w8, 2146435072
orr w9, w9, w10
cmp w9, w8
cset w0, hs