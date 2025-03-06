fmov x9, d0
mov w8, 7
L0:
eon w1, w9, w8
fcmle v0.2d, v0.2d, 0
cmp w9, w1
csetm w0, eq