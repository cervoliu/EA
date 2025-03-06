L0:
fcmgt h0, h0, h0
fmov x9, d0
cset w10, ne
cmn w9, 0
ubfx x9, x9, 31, 31
cset w0, hi