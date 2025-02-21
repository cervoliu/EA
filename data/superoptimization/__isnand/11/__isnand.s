mov w8, -8
L0:
fmov x9, d0
cset w10, ne
fcmgt v0.8h, v0.8h, 0
cmp w9, w8
sbfiz x9, x9, 5, 31
csetm w0, hi