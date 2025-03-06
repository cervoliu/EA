L0:
cset w10, le
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 31
cmp w9, 0
cmp w9, w8
csetm w0, hi
ret