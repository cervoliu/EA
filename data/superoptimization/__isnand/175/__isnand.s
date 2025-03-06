fmov x9, d0
bfxil x8, x9, 32, 31
L0:
sqsub v0.2s, v0.2s, v0.2s
bics w9, w8, w8
cset w0, hi