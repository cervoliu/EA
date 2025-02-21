L0:
mov w8, 2139095040
fmov w9, s0
cmp w9, w8
cset w0, eq
orn x10, x0, x1, asr 24