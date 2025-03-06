L0:
fmov x9, d0
cset w10, ne
mov w8, 2146435072
ubfx x9, x9, 32, 31
cmp w9, w8
adc w9, w9, w10
cset w0, hi