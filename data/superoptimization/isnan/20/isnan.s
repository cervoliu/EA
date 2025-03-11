L0:
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, 2146435072
csetm w10, hs
cmp w9, w8
orr w10, w9, w10
csetm w0, hi