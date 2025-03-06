subhn v0.4h, v0.4s, v0.4s
fmov x9, d0
ubfx x9, x9, 32, 31
cmp w9, 16
cset w0, hi
mov w8, 2146435072
L0: