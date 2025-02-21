fneg h0, h0
mov w8, 64
dup v0.2s, v0.4s[3]
fmov x9, d0
L0:
ngcs w9, w8
csetm w0, hi