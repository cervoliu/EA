fmov x9, d0
mov w8, -6
uaddl2 v0.4s, v0.8h, v0.8h
sbcs w1, w8, w10
L0:
csetm w0, gt