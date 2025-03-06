mov w8, -5
L0:
tst w8, w8
csetm w0, vs
fmaxnmp v0.4h, v0.4h, v0.4h