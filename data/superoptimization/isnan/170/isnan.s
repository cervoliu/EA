L0:
sshl v0.16b, v0.16b, v0.16b
fmov x9, d0
cmn w9, 1
cset w10, eq
csetm w0, hi
rev32 x1, x0