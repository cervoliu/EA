fmov x9, d0
fminp v0.2d, v0.2d, v0.2d
cmn w9, 7
fneg s0, s0
cset w0, hs
L0: