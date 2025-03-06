L0:
fmov x9, d0
fneg v0.2d, v0.2d
mov w8, 2146435072
ubfx x9, x9, 6, 31
cmp w9, w8
csetm w0, hi
ret