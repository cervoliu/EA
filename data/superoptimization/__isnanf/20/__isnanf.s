fmov w9, s0
L0:
mov w8, 2139095040
cmp w9, w8
cset w0, ge
sshll v0.8h, v0.8b, asr 0