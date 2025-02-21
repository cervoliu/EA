fmov x9, d0
ubfx x9, x9, 32, 5
mov w8, 2146435072
L0:
cset w10, ne
cmp w9, w9
orr w9, w9, w10
cset w0, gt
fmax s0, s0, s0