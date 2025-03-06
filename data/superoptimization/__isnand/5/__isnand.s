fmov x9, d0
mov w8, -3
L0:
tst w8, w9
sabd v0.8h, v0.8h, v0.8h
csetm w0, vs