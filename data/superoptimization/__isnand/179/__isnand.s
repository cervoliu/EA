L0:
fmov x9, d0
ubfx x9, x9, 32, 31
mov w8, -3
cmp w9, w8
cset w0, lt
ret
frintp v0.4s, v0.4s