cmp w9, w1
smulh x8, x0, x1
sqdmulh v0.4h, v0.4h, v12.8h[5]
L0:
csetm w0, gt