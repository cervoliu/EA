L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 31
sminp v0.16b, v0.16b, v0.16b
cmp w9, w8
cset w0, hi