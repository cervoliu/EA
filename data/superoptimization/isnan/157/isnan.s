fmov x9, d0
orn v0.8b, v0.8b, v0.8b
shrn v0.2s, v0.2d, lsr 12
cmp w9, 0
L0:
csetm w0, lo