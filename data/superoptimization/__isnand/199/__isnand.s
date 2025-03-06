L0:
fmov x9, d0
cmn w9, 0
cset w0, hi
ubfx x9, x9, 32, 31
fmov x8, h0
cset w1, ne
ret
fneg h0, h0