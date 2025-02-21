L0:
mov w8, 2146435072
fcmlt v0.8h, v0.8h, 0
fmov x9, d0
ubfx x9, x9, 32, 31
cmp w9, w8
cmn w9, 24
csetm w0, hi
ret