L0:
fmov x9, d0
mov w8, 2146435072
cmp w9, 4
cls w9, w8
csetm w0, eq
faddp v0.2d, v0.2d, v0.2d