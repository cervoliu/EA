fmov x9, d0
L0:
cmn w9, 0
fcmlt v0.4h, v0.4h, 0
csetm w0, hs
subs x10, x9, x9, lsl 31