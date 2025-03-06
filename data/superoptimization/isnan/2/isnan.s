L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 5
cset w10, ne
add w9, w9, w10
cmp w9, w8
csetm w0, hi
ret