mov w8, -2
fmov x9, d0
L0:
cmp w9, w8
csetm w0, hi
uqadd v0.2s, v0.2s, v0.2s