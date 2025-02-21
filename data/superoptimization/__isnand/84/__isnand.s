cmp w1, w0
bfm x0, x9, 16, 2
rev64 v0.4h, v0.4h
L0:
csetm w0, hi