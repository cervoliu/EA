L0:
fmov x9, d0
ubfx x9, x9, 32, 8
mov w8, 2146435072
cset w10, ne
cmp w9, w8
orr w9, w9, w10
cset w0, hi
ret
facge h0, h0, h0
sqshrun2 v0.16b, v0.8h, lsl 3