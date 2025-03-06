L0:
mov w8, 2146435072
cmp w8, w8
fmov x9, d0
cset w0, hi
ubfx x9, x9, 7, 31
cset w10, ne
orr w9, w9, w10
ret
umlsl v0.4s, v0.4h, v0.4h