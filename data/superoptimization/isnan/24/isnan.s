L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x8, 32, 5
cmp w9, w8
csetm w0, hi