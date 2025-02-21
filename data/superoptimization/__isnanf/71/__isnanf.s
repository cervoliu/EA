fmov w9, s0
mov w8, 24
negs w9, w8
cset w0, ge
L0:
urshr v0.8b, v0.8b, asr 1