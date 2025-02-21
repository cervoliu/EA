fmov x9, d0
L0:
mov w8, -32
ngcs w9, w8
csetm w0, eq
fminp v0.8h, v0.8h, v0.8h