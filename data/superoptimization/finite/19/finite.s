L0:
fmov x9, d0
ubfx x9, x9, 3, 31
mov w8, -128
lsr w0, w8, 31
ret
fminv s9, v8.4s