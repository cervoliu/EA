fmov w9, s0
L0:
mov w8, 64
cmn w9, w8
csetm w0, vs
umov x8, v0.2d[0]