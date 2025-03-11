fmov x9, d0
csetm w1, ge
mov w8, -64
L0:
cmp w9, w8
csetm w0, hi
fmov w8, h0