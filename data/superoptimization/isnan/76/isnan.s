L0:
fmov x9, d0
csetm w10, ne
mov w8, 2146435072
ubfx x9, x9, 32, 8
bic w9, w9, w10
tst w9, w8
cset w0, hi
ret