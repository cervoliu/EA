L0:
fminnm s0, s0, s0
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, 2146435072
cmp w9, w8
cset w0, hi