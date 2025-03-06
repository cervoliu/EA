L0:
fmov x9, d0
ubfx x9, x9, 6, 31
mov w8, 2146435072
cmp w9, w8
facge s0, s0, s0
cset w0, hi
ret
sabal v0.8h, v0.8b, v0.8b