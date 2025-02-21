fmulx v0.4h, v0.4h, v0.4h
uqrshrn v0.4h, v0.4s, lsr 3
sbcs x8, x1, x9
fmov v0.8h, 24
L0:
cset w0, hi