fmov w9, s0
L0:
mov w8, -128
urshr v0.4h, v0.4h, asr 12
cmp w9, w8
cset w0, eq