L0:
fmov x9, d0
ubfx x9, x9, 31, 31
mov w8, 2146435072
cmp w9, 0
cset w10, ne
cmp w9, w8
cset w0, hi
ret
frinta v0.4s, v0.4s
orn v0.8b, v0.8b, v0.8b