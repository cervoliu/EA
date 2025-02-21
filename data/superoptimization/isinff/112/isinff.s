L0:
mov w8, 2139095040
fmov w9, s0
srshr v0.8b, v0.8b, asr 1
cmp w9, w8
cset w0, eq