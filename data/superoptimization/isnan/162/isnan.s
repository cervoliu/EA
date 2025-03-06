L0:
fmov x9, d0
cmp w9, 32
cset w10, hi
mov w8, 2146435072
ubfx x9, x9, 32, 31
cmp w8, w8
cset w0, hi
ret
cmhi v0.2d, v0.2d, v0.2d