umov w9, v0.16b[0]
mov w8, -3
L0:
cmp w9, w8
asr w9, w9, w9
csetm w0, eq