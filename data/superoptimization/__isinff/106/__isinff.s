mov w8, 32
clz x9, x1
cmp w9, w8
ushll2 v0.4s, v0.8h, asr 3
L0:
csetm w0, vs