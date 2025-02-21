L0:
fmov x9, d0
ubfx x2, x9, 32, 31
cmn w9, 0
cset w0, hi
fminnmp v0.2d, v0.2d, v0.2d
cset w10, ne
ret