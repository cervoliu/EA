L0:
fmov x9, d0
fmov x10, h0
ubfx x9, x9, 32, 3
mov w8, 2146435072
cmp w9, w8
csetm w0, ge