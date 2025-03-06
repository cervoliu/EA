mov w8, 2146435072
cls v0.8h, v0.8h
fmov x9, d0
L0:
bfxil x1, x9, 12, 31
cmp w9, w8
cset w0, hi