L0:
fmov x9, d0
cset w9, ne
sbfx x9, x9, 32, 31
mov w8, 48
tst w9, w8
cset w0, hi