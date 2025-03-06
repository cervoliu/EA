mov w8, 10
fmls v0.2s, v0.2s, v0.2s
cset w1, ne
ngcs w9, w8
L0:
csetm w0, ge