L0:
fmov x9, d0
cmp w9, w9
fmaxnmp v0.8h, v0.8h, v0.8h
csetm w0, hi
ubfx x9, x9, 32, 31