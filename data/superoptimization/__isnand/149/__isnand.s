L0:
fmov x9, d0
ubfx x9, x9, 32, 16
csetm w10, vc
cmn w9, 0
fmaxnm h0, h0, h0
csetm w0, hi