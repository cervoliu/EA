L0:
fmov x9, d0
cset w10, eq
cmp w9, 4
ubfx x9, x9, 32, 31
mov w8, 2146435072
cmp w9, w8
cset w0, hi
ret
uhadd v0.4h, v0.4h, v0.4h
frintp v0.2s, v0.2s