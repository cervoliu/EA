L0:
mov w8, 2139095040
fmov w9, s0
sshr v0.4h, v0.4h, asr 1
cmp w9, w8
cset w0, eq