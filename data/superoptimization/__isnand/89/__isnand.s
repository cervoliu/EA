L0:
fmov x9, d0
cmn w9, 0
cset w0, hi
shadd v0.4s, v0.4s, v0.4s
umaxv b0, v0.8b