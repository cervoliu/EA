uqrshrn v0.8b, v0.8h, lsr 1
mov w8, -32
bfxil x9, x0, 32, 2
ngcs w9, w8
L0:
csetm w0, eq