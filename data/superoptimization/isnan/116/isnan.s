fmov x9, d0
fcmle v0.2s, v0.2s, 0
shrn v0.2s, v0.2d, lsr 31
ubfx x9, x9, 32, 31
L0:
mov w8, 2146435072
cmp w9, w8
csetm w0, hi