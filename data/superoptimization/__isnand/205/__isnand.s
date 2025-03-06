L0:
fmov x9, d0
mov w8, -24
cmp w9, w8
csetm w0, hi
csetm w10, ne
facgt h0, h0, h0