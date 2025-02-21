L0:
fmin h0, h0, h0
fmov x9, d0
mov w8, 2146435072
cmp w9, 0
cset w10, ne
sbfx x9, x9, 32, 31
cmp w9, w8
csetm w0, hi
ret