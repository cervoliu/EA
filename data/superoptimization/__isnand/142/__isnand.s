mov w8, 2
fmov x9, d0
cmn w9, 0
rev16 w9, w8
L0:
csetm w0, hi
ubfiz w9, w8, 8, 4