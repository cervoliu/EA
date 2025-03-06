L0:
fmov x9, d0
cmn w9, 0
cset w10, ne
bfxil x9, x9, 31, 31
cset w0, hi