mov w8, -64
ngcs w9, w8
srsra v0.8h, v0.8h, lsr 12
L0:
csetm w0, eq