fmov x9, d0
uminv s0, v0.4s
L0:
rsubhn v0.4h, v0.4s, v0.4s
cmn w9, 8
cset w0, hi