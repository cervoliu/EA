mov w8, 4
L0:
fmov x9, d0
negs w9, w8
csetm w0, eq
cmp w0, w8, lsr 16
fmaxnm s0, s0, s0