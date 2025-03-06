mov w8, 2146435072
fmov x9, d0
L0:
negs w9, w8
abs v0.4h, v0.4h
ubfx x9, x9, 32, 31
csetm w0, hi