L0:
fmov x9, d0
facgt s0, s0, s0
cmp w9, w9
fcmle v0.4s, v0.4s, 0
csetm w0, vs