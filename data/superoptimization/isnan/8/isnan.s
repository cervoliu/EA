L0:
fmov x9, d0
bfxil x9, x9, 32, 31
mov w8, 2146435072
tst w9, w8
cset w10, ne
orr w9, w10, w10
orr w9, w9, w10
cset w0, hi
ret