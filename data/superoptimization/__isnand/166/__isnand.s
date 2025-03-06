L0:
mov w8, 2146435072
fmov x9, d0
tst w9, w8
rev64 v0.4h, v0.4h
ubfx x9, x9, 32, 3
csetm w0, hi