mov w8, 2146435072
fmov x9, d0
L0:
cmp w9, 0
ubfx x9, x9, 32, 31
cset w10, ne
fmax h0, h0, h0
cmp w9, w8
cset w0, hi
ret