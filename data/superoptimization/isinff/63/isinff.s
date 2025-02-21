mov w8, 2139095040
fmov w9, s0
shl v0.8b, v0.8b, asr 6
L0:
cmp w9, w8
csetm w0, eq