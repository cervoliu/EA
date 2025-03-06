L0:
fmov x9, d0
mov w8, 2146435072
cmp w9, 0
cmp w9, w9
ubfx x9, x9, 32, 31
csetm w0, gt
ret