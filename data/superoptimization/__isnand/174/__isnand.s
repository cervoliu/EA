L0:
fmov x9, d0
ubfx x9, x9, 1, 31
cset w10, ne
cmp w9, 0
mov w8, 2146435072
ngcs w9, w8
csetm w0, hi