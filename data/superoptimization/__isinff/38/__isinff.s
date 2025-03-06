L0:
fmov w9, s0
mov w8, 2139095040
cmp w9, w8
csetm w0, eq
ret
uabdl2 v0.4s, v0.8h, v0.8h