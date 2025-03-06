L0:
fmov x9, d0
cset w10, ne
cmp w9, 0
adcs w9, w9, w10
fcmgt v0.8h, v0.8h, 0
csetm w0, hi