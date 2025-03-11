mov w8, 2146435072
cset w10, le
fmov x9, d0
ubfx x9, x9, 32, 31
L0:
cmp w9, w8
csetm w0, hi
bics w9, w9, w10