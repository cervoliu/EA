L0:
fmov x9, d0
mov w8, 2146435072
cmp w9, 4
ubfx x9, x9, 32, 4
cset w10, ne
cmp w9, w8
cset w0, hi
ret
frintp v0.4s, v0.4s
fcmeq s0, s0, s0