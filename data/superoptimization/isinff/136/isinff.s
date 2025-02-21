L0:
mov w8, 2139095040
fmov w9, s0
cmp w9, w8
cset w0, eq
rshrn v0.2s, v0.2d, asr 2