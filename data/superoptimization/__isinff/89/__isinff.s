L0:
fmov w9, s0
sqrshrun2 v0.16b, v0.8h, asr 7
mov w8, 2139095040
cmp w9, w8
cset w0, eq