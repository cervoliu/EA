fmov x9, d0
mov w8, -24
L0:
cmp w9, w8
fminnmp v0.4s, v0.4s, v0.4s
csetm w0, hs