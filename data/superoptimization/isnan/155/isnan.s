mov w8, 2
fmov x9, d0
L0:
cmn w9, 64
csetm w0, hi
saddw2 v0.8h, v0.8h, v0.16b