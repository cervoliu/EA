L0:
fmov x9, d0
ngcs w0, w9
ushll v0.8h, v0.8b, lsr 5
cset w0, hi
addhn v0.4h, v0.4s, v0.4s