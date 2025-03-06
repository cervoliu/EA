L0:
fmov x9, d0
facge s0, s0, s0
sqabs v0.2s, v0.2s
cmn w9, 64
cset w0, hi