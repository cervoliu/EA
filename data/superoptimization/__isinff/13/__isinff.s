L0:
mov w8, 2139095040
fmov w9, s0
shrn2 v0.8h, v0.4s, asr 16
cmp w9, w8
cset w0, eq