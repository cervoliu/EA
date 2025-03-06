mov w8, 64
csetm w10, ne
fmov x9, d0
L0:
fcmge d0, d0, d0
cmp w9, w8
csetm w0, eq