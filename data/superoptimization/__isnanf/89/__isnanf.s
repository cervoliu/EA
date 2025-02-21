L0:
mov w8, 2139095040
fmov w9, s0
cmp w9, w8
smull v0.4s, v0.4h, v0.4h[3]
csetm w0, gt