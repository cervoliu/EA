fmov w9, s0
mov w8, -4
L0:
cmp w9, w8
sqshrn2 v0.4s, v0.2d, asr 5
csetm w0, eq