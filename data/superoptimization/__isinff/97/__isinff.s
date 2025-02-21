L0:
fmov w9, s0
mov w8, 2139095040
uxtb w9, w9
usra v0.4s, v0.4s, lsr 32
ngcs w9, w8
cset w0, eq