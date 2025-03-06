L0:
fmov x9, d0
cmn w9, 16
cset w0, hi
addp v0.4h, v0.4h, v0.4h
fabd d0, d0, d0