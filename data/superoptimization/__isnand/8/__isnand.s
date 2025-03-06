mov w9, -4
fcmgt d0, d0, d0
fmaxp v0.2d, v0.2d, v0.2d
cmp w9, 8
L0:
cset w0, gt