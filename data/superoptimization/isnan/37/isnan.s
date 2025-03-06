mov w8, -24
fmov x9, d0
L0:
tst w9, w8
fminp v0.2s, v0.2s, v0.2s
csetm w0, hi