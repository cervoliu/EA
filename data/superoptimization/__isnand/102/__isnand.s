fmov x9, d0
smaxp v0.16b, v0.16b, v0.16b
mov w8, 2146435072
L0:
ubfx x9, x9, 32, 31
cmp w9, w8
csetm w0, hi