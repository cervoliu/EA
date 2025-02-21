L0:
fmov x9, d0
cset w10, ne
ubfx x9, x9, 6, 31
mov w8, 2146435072
movn w0, 6, 0
cmp w9, w8
csetm w0, hi
orr w9, w9, w10