L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 31
fabs s0, s0
cmp w9, w8
cset w0, hi
smull v0.2d, v0.2s, v0.2s[1]
csetm w10, ne
ret