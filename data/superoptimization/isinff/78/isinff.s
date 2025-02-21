L0:
fmov w9, s0
sshll2 v0.8h, v0.16b, asr 1
mov w8, 2139095040
cmp w9, w8
cset w0, eq