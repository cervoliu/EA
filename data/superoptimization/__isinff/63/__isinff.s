mov w8, -16
ngcs w8, w8
L0:
csetm w0, eq
shsub v0.16b, v0.16b, v0.16b