L0:
fmov x9, d0
cmp w9, 0
uqrshrn2 v0.4s, v0.2d, lsr 12
fminnmp v0.2s, v0.2s, v0.2s
csetm w0, lo