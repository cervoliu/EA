L0:
fmov x9, d0
cmp w9, w9
mov w9, 128
clz v0.2s, v0.2s
csetm w0, hi