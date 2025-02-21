L0:
fmov x9, d0
cmn w9, 0
csetm w10, ne
mov w8, -16
ror w9, w9, w10
csetm w0, hi