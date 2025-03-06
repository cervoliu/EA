fmov x9, d0
fcmle v0.4h, v0.4h, 0
cmn w9, 24
L0:
subhn2 v0.4s, v0.2d, v0.2d
cset w0, hi