fmov x9, d0
mov w8, 5
L0:
fmulx v0.2s, v0.2s, v0.2s
cmn w8, w8
csetm w0, hi