L0:
mov w8, -16
fmov x9, d0
fneg h0, h0
ubfx x9, x9, 32, 31
cmp w9, w8
csetm w0, hi