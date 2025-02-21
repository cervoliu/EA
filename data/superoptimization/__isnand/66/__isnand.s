L0:
fmov x9, d0
ubfx w8, w9, 12, 7
mov w8, 2146435072
fcmgt v0.8h, v0.8h, 0
ngcs w9, w8
cset w0, ge