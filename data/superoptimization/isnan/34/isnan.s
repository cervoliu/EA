mov w8, -7
fmov x9, d0
L0:
negs w9, w8
fminp v0.4s, v0.4s, v0.4s
csetm w0, le